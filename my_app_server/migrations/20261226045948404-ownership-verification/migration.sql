BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "item_report" ADD COLUMN "verificationData" text;
ALTER TABLE "item_report" ADD COLUMN "reservedClaimId" bigint;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "ownership_claim" (
    "id" bigserial PRIMARY KEY,
    "reportId" bigint NOT NULL,
    "claimantId" uuid NOT NULL,
    "relatedLostReportId" bigint,
    "answers" text NOT NULL,
    "explanation" text,
    "evidence" text,
    "status" text NOT NULL,
    "verifiedCharacteristics" boolean NOT NULL DEFAULT false,
    "verifiedEvidence" boolean NOT NULL DEFAULT false,
    "flagged" boolean NOT NULL DEFAULT false,
    "reviewNotes" text,
    "requestMessage" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "ownership_report_claimant_idx" ON "ownership_claim" USING btree ("reportId", "claimantId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ownership_event" (
    "id" bigserial PRIMARY KEY,
    "claimId" bigint NOT NULL,
    "reportId" bigint NOT NULL,
    "actorId" uuid NOT NULL,
    "action" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);


--
-- MIGRATION VERSION FOR my_app
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('my_app', '20261226045948404-ownership-verification', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226045948404-ownership-verification', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
