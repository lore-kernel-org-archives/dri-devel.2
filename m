Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36638606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 08:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G5KRzF2r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A5AC10EDD4;
	Mon, 21 Dec 2026 08:36:17 +0000 (UTC)
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com
 [74.125.224.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02AAA10E20D
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:08:01 +0000 (UTC)
Received: by mail-yx1-f49.google.com with SMTP id
 956f58d0204a3-681fc99628bso125415d50.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 19:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797822480; x=1798427280; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=msmKi7FvkI90pTd2z1+BkPv92HcXhf4BlDUfO5QKxw4=;
 b=G5KRzF2rK5I3IKy3o3Y6U76M2KRKOmoHqxsCA/Wggw4XDmyuSdoWuZZSYNtut8xUDk
 nlj9Dq9gDq9QlQdDN/LXfVEfDOp0xjNG68R4e+tAcerNPMWWdWkGAd/hCxRy9uwIVFOp
 hTjey08h3rb8xY8YUiDVfxU/v2q00J11OCWdIfim8afyd30z2uccRpzUVLuYcrW86Age
 eYksUIDzT8JJjEXVVq30/TqeYHUwA5Yey0Ek6Q+fb37DfQkCx99hxv/Y+4+5T+8trh7g
 kS7eBAcKD36+DWrE7457ubLUofopIyM0n4r+ZOXJHqLptUR7HuRCKNtWDQwHvZtzZou/
 Tsdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797822480; x=1798427280;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=msmKi7FvkI90pTd2z1+BkPv92HcXhf4BlDUfO5QKxw4=;
 b=0Cks5DI6HUkm6IyxkvmAg51f8dZjESJjcqiF9Wz+/i389Om+tHJdW473IgyswzVPVn
 AANOQX1CwIafZ0n2zKLCAI1ApjqbE++6fI/VzgpLjZ5/zE5aUbuWOwtkqXIG+GufELVY
 pEUKPMdzvmMDptg5ygl+mQOMX5zvFkh+5GZNGuQZyxQ2HwI2skdmi7cbJbFrWs6aPnZo
 2wgOhHM0LeKifAAHSBZkwLeWnfjUPpYf42/ajPX7YYvRcSwKd6DgO+zIk8a+Obe+VlWy
 WW+PcFrO8gVmvHm8gfCtDgoSh5e1xtfo0KsgAKR+JDUgpZGDTVRUg6c7oedu/+J36N/x
 Czwg==
X-Forwarded-Encrypted: i=1;
 AL+hErFBl5lUXl2mkqhfHZ2w85Ck+/F4yS8FqmwW9BXAgflPNMkdlROKW0ZvY9/cxwlQIIx26+o/S8j10q8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE8WrG2/hnVmlJpZlB38QKIWXxk6V8C674jp97/sU7KZArw78rF
 3MBul0teLc+3a8DSCYkCfGE2to47Gio5VcVuut0+9dy6HRzoY9Vki4F7
X-Gm-Gg: AZFdTZeIyRWF34a6YsJrHHKEPW6V27Leu21VSAeHvCSfSXps0tW0hkmX56rzhEH5CHW
 nrb0t8rZeUrZxOaw6Sj9vtLYdmc8cqshk5vw0T4e0YgxeN4kLUaa2RKoqstSBofNWfU0qN1XBBA
 yAZ3ilpUySI/L3jwqyb68TpWBn1tefbWLAy2Ltxq3jhwN0tBHLtpNBDc1RTLbR6d4y8sy3Bk243
 RkCWq+8BUwtOv6a08ey9pXB90B0yrNXo1ECEhBB2sFr8WgvoNMOCck9knW9QZbSszJotnUXD/RQ
 c5DumPewftgJec68IgGaRt2AOMJsq6UzTYJPTzB7eHLUvv7BwMLQQKuoETYyYHrjY00+i8etWmT
 5EJ/m4a13nhdD5inaMyyCBhK7Lamf790khjyVDcQ6T4N12S0dXIGb2xGRh0ndg53LVxYemZRbS0
 q6ST6SA1Y6biGQyzF23gk6pe4FbdHaygak6cf+Ew1Z7rd0OWfQsFKh1zmoJUzvvyJpH0OD/m/9l
 Ewu7y/G32uQ0RkK+m2jsa1S9ssV1SB3m6GPnpKkwrIUJEQSEWtuXWgbob7jpkTkTVAbETCaT8F8
 mRbq96wAJLVXmk08nr4wL2vdcZTjxTrDtwDr4Png72sxV1hbT3UYkI8et722HP9ygpEbXyQ3YZO
 cHNMLFC4=
X-Received: by 2002:a05:690e:1347:b0:67d:c046:4f71 with SMTP id
 956f58d0204a3-681d9dd9e73mr2190607d50.23.1797822479728; 
 Sun, 20 Dec 2026 19:07:59 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d91aeaa6sm2307973d50.0.2026.12.20.19.07.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 19:07:59 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
 Michal Wajdeczko <michal.wajdeczko@intel.com>,
 Guangshuo Li <lgs201920130244@gmail.com>
Subject: [PATCH] drm/xe/pf: Reject zero-size VRAM migration packets on restore
Date: Mon, 21 Dec 2026 03:07:58 +0000
Message-ID: <20261221030758.2621914-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 21 Dec 2026 08:36:09 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pkt_init() returns success for a migration data packet of size 0
without allocating anything, which only the trailer packet needs. A
VRAM packet of size 0 written to the restore stream is therefore
complete after its 24-byte header with data->bo NULL, and
xe_sriov_pf_migration_restore_produce() queues it for the restore
worker. A VRAM header with an unsupported version is queued the same
way with a non-zero size, because xe_sriov_packet_write_single() does
not check the header error.

In the worker, pf_restore_vf_vram_mig_data() passes the NULL data->bo
to __pf_save_restore_vram() if the offset and size lie inside the VF's
VRAM, and drm_exec_lock_obj() then calls drm_gem_object_get() on a
NULL object in the PF control worker. A VF without VRAM is not
affected. The header comes from the holder of the VF's resume file in
xe-vfio-pci, normally the VMM, or from root through the PF's debugfs
file migration_data.

Refuse a VRAM packet that has no size or no buffer object in
xe_sriov_pf_migration_restore_produce(), before it is queued. The write
then fails with -EINVAL and the packet is freed on the existing error
path. Only VRAM is covered: GGTT, MMIO and GuC packets with an
unsupported version are still queued with a NULL data pointer, which
their restore functions then read through (by reading the code only).

The new KUnit case hands the produce function an empty VRAM packet.
Under UML on drm-xe-next 7a89d49b66e1 the suite passed with this patch.
Without the check the case crashed the test kernel: the packet went on
to the GT restore code, which read per-VF state the test device does
not set up. Test-only cases writing through
xe_sriov_pf_migration_write() with stub GT state saw both VRAM packets
queued without the check and refused with it. Not run on Xe SR-IOV
hardware, and the restore worker never ran.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Fixes: 49cf1b9b609f ("drm/xe/pf: Handle VRAM migration data as part of PF control")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: James Widner <jameswidner2@gmail.com>
---
Guangshuo Li's unmerged "drm/xe/pf: clear pending packet on header init
failure" (https://lore.kernel.org/all/20260708071502.722393-1-lgs201920130244@gmail.com/)
makes xe_sriov_packet_write_single() stop after a failed header
initialization, which would also cover the other packet types; this
patch does not replace it.

Among the stable branches this applies only to 7.3.y: 6.19.y to 7.2.y
do not have the KUnit file it extends.

The test code and the logs are available on request.

Base: drm-xe-next 8ec0a4d415ef. The touched files are unchanged in
drm-xe-next 7a89d49b66e1, drm-xe-fixes d0147a1e569a and mainline
015013480955 (checked 2026-12-19).

 .../gpu/drm/xe/tests/xe_sriov_packet_kunit.c  | 20 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_migration.c    |  3 +++
 2 files changed, 23 insertions(+)

diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
index c2720b461..bd8aefc81 100644
--- a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
@@ -75,8 +75,28 @@ static void test_descriptor_init(struct kunit *test)
 	}
 }
 
+static void test_restore_rejects_empty_vram(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct xe_sriov_packet *data;
+
+	data = xe_sriov_packet_alloc(xe);
+	KUNIT_ASSERT_NOT_NULL(test, data);
+
+	/* a complete VRAM header with no payload and no buffer object */
+	data->hdr.version = XE_SRIOV_PACKET_SUPPORTED_VERSION;
+	data->hdr.type = XE_SRIOV_PACKET_TYPE_VRAM;
+	data->hdr.size = 0;
+	data->hdr_remaining = 0;
+
+	KUNIT_EXPECT_EQ(test, -EINVAL,
+			xe_sriov_pf_migration_restore_produce(xe, TEST_VF, data));
+	xe_sriov_packet_free(data);
+}
+
 static struct kunit_case sriov_packet_test_cases[] = {
 	KUNIT_CASE(test_descriptor_init),
+	KUNIT_CASE(test_restore_rejects_empty_vram),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
index 150a24111..76f62ef4d 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
@@ -252,6 +252,9 @@ int xe_sriov_pf_migration_restore_produce(struct xe_device *xe, unsigned int vfi
 	struct xe_gt *gt;
 
 	xe_assert(xe, IS_SRIOV_PF(xe));
+	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_VRAM &&
+	    (!data->hdr.size || !data->bo))
+		return -EINVAL;
 
 	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_DESCRIPTOR)
 		return pf_handle_descriptor(xe, vfid, data);

base-commit: 8ec0a4d415ef6e1ec44edd2e3386f028e8182f7e
-- 
2.43.0

