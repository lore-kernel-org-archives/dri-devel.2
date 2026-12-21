Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 205A0606A333
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l1EttsHO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B058C10F7CD;
	Tue, 22 Dec 2026 08:35:28 +0000 (UTC)
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com
 [74.125.224.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A5BE10F575
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 11:40:59 +0000 (UTC)
Received: by mail-yx1-f44.google.com with SMTP id
 956f58d0204a3-681e5bf3614so1117253d50.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797853258; x=1798458058; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LixDejokRrOvI1FE7NdVYK+eoaoCBjKZuSzF17cBGSM=;
 b=l1EttsHOPtedXG1kNKiH4I43+4BOAwYufuW2nBhYErXjfCIv4x3DkQNS2AMQYufrQV
 zLH2mjgBq9VUabZytIEFMXoqb7ylv60ZJ+wnUdU/qqGVo5jCHJXbWVgknDxnFRBcPGpO
 hqzQw9SWRYFo3UgmTbJgUpKnxLssi2vjCSspLOHtV3gbWqbOVBwUgwIZtl4CMF/eLHVi
 GXrZxydYLGuJc8Q5fG6ns/wuJ7XGZwJ5tH6iOy2XTBJsTB7HOjMzcKNvctfyfSZEBOgq
 zX42vhSU51uyJgvguKvq5lzoxT72VsqSI4bs2E+3iHmGt0Rcxabx+pAVlLkSduHT6KOm
 H0TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797853258; x=1798458058;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LixDejokRrOvI1FE7NdVYK+eoaoCBjKZuSzF17cBGSM=;
 b=JEoXiEitRlKox9XoUechxKk2ZpjJAP44Ms6lgjCmkqih/LblhI6mzoDKLE3qEXwYAb
 xWRrRr4+IIudr4WS7KwNREWwOn+pDgyTdITXVSmvrMlfy92yXYRMWWu3VQyQzJ6jV0mc
 FxcI/g8vx92dGZhrTrWinmR2STE5n0sgVE5xqPGJ+6/VM6xZI22KTw5Jv1la+wA+U7dI
 s4lduqtyXQWk6G6/UWzd+RY40p9q+N5MtP4PGyzAHd4tIacUL42sysMOZzwWCdPXC9Qu
 RM5eyMX9C+64r4I0+Z2jV3mpXV017v1ctnIQeHmNl7WJWZUO1xltw9mf9OE7bUZrNguH
 2QWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFNxqzMNSPzwBxOgFki0cqmAOqmerVfQVYYBid1k0zWz9C4HhUuS7ssYbltm2KZ+ny1r4drfRZlOys=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGOHjETOzuGsKe9FpDhsHySO2HTdJ7/KBCArpvhpri1a3CWlY3O
 3m+phdIszGz8sNlsWANCK5MoiNXaYwIDxO5PGBVi+RywQ5s5Am2ZkLL3
X-Gm-Gg: AZFdTZdq+d1sKYuZAo5l8FFXlPc+Qv3uevOkBeTMHBOjDCtS2/BWiruDdD3GzIjD3KN
 yFmPo41xcoi7GvCVv6yNwxgf6uQfjX9lkYBHqxooGaG3zuW19s+DVjmzfv1PLFo9T3FoQJrJj0/
 wxStvjfTpIGyG7+g/OTL5JqTKfLVbUVIsBq0A63E1E9LrH9w0ZJUVxwaJdC2/iZ2uMbybIF56Gu
 LqVPpOAqJ1HYgeZ3gTnvv6pYP01W3fgg9dzQ0SST5qkY7jRWloJLfWiX+6grtiG1+6kPQl0+4HS
 v2uRQXDx/smOYoGCIizllAowG3yUHBaqkA/+bPxvcE1aJiiWhTcA0g+fHy9aswDk5TPb//zJl3D
 DhZItyeZQkz4d/lDw3+NU7qPIy9FqmTW+Y4W7QH0luRvEJsAv0/U+K7njOqk+AiT+974PjzTA5h
 V6n4YB2LrwVoGunS4N9ZtcQG7PuSxsLCfJUBOAmrjOQYNINbn83w0/yG95SkCLTOCb2BVV7ekWU
 hDyRDRqUWEok23QIMzYCPr+tWpKPaeUNTkMetU2jlmHsXBiGIMkWFSGXrql4NeCMOScL2zYEWV4
 2EyrL7jnO9AEIHJcGL0I+5m9PgsURN8EmFueZdZ1pYcebHb+Uw4OWzCoL7MA/hIjbukeCVL2ZkA
 tEyQpGa+WxI+NV8uP8Aqd6jFgKWStOJF+FecgsgfOmiHkO/VwdQ==
X-Received: by 2002:a05:690e:4388:b0:680:afe4:80b8 with SMTP id
 956f58d0204a3-681d9eada05mr987095d50.30.1797853258211; 
 Mon, 21 Dec 2026 03:40:58 -0800 (PST)
Received: from mm-saas.. (h37.29.184.173.dynamic.ip.windstream.net.
 [173.184.29.37]) by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681d94bd9b0sm2639111d50.9.2026.12.21.03.40.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 03:40:56 -0800 (PST)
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
Subject: [PATCH v2] drm/xe/pf: Reject zero-size migration packets on restore
Date: Mon, 21 Dec 2026 11:40:55 +0000
Message-ID: <20261221114055.1285852-1-jameswidner2@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:34:15 +0000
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

The same missing backing affects the other payload-bearing packet
types: a zero-size descriptor skips the DEVID/REVID checks, and a
zero-size GuC packet reaches drm_suballoc_insert() and its
WARN_ON_ONCE(!size). An unsupported-version descriptor with a
non-zero, 4-byte-aligned size reaches xe_guc_klv_count() with a NULL
data->vaddr and dereferences it.

Reject a zero size for every packet type except the trailer in
pkt_init(), so all payload-bearing types must have backing storage.
Then refuse a non-trailer packet with no size or no data->vaddr in
xe_sriov_pf_migration_restore_produce(), before it is queued; this
also catches the unsupported-version headers that
xe_sriov_packet_write_single() still queues after the failed header
initialization. The write then fails with -EINVAL and the packet is
freed on the existing error path. Testing data->vaddr instead of the
VRAM-specific data->bo keeps the union member private to
xe_sriov_packet.c.

The KUnit case checks xe_sriov_packet_init_from_hdr() and the produce
function for zero-size and unsupported-version headers of every
payload type, and that a zero-size trailer still initializes. Under
UML on this base the suite passed with this patch, and a W=1 build of
the touched objects was clean. Not run on Xe SR-IOV hardware, and the
restore worker never ran.

This finding was researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the submission
and take responsibility for it.

Reported-by: Sashiko AI review <sashiko@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261221030758.2621914-1-jameswidner2@gmail.com?part=1
Fixes: 49cf1b9b609f ("drm/xe/pf: Handle VRAM migration data as part of PF control")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Reject a zero size for every packet type except the trailer in
  pkt_init(), not just VRAM in the restore router, so empty packets of
  any payload type are refused where their backing is allocated.
- Check !data->hdr.size || !data->vaddr for every non-trailer packet in
  xe_sriov_pf_migration_restore_produce(), which catches unsupported-
  version headers queued without backing for all types and stops
  reading the VRAM-only data->bo union member directly.
- Extend the KUnit case to all payload types, covering both the
  zero-size and unsupported-version cases.
- Use KUNIT_ASSERT_EQ for the negative producer checks, so a regression
  stops the test instead of continuing with a packet the producer may
  have freed.
---
Guangshuo Li's unmerged "drm/xe/pf: clear pending packet on header init
failure" (https://lore.kernel.org/all/20260708071502.722393-1-lgs201920130244@gmail.com/)
makes xe_sriov_packet_write_single() stop after a failed header
initialization and clear the pending packet; this patch does not
replace it.

Among the stable branches this applies only to 7.3.y: 6.19.y to 7.2.y
do not have the KUnit file it extends.

The test code and the logs are available on request.

Base: drm-xe-next 8ec0a4d415ef. The touched files are unchanged in
drm-xe-next 7a89d49b66e1, drm-xe-fixes d0147a1e569a and mainline
015013480955 (checked 2026-12-19).

 .../gpu/drm/xe/tests/xe_sriov_packet_kunit.c  | 41 +++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_packet.c          |  2 +-
 drivers/gpu/drm/xe/xe_sriov_pf_migration.c    |  4 ++
 3 files changed, 46 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
index c2720b461..c518c8fb6 100644
--- a/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_sriov_packet_kunit.c
@@ -75,8 +75,49 @@ static void test_descriptor_init(struct kunit *test)
 	}
 }
 
+static void test_restore_payload(struct kunit *test)
+{
+	static const enum xe_sriov_packet_type types[] = {
+		XE_SRIOV_PACKET_TYPE_DESCRIPTOR,
+		XE_SRIOV_PACKET_TYPE_GGTT,
+		XE_SRIOV_PACKET_TYPE_MMIO,
+		XE_SRIOV_PACKET_TYPE_GUC,
+		XE_SRIOV_PACKET_TYPE_VRAM,
+	};
+	struct xe_device *xe = test->priv;
+	struct xe_sriov_packet *data;
+	unsigned int i;
+
+	data = xe_sriov_packet_alloc(xe);
+	KUNIT_ASSERT_NOT_NULL(test, data);
+	data->hdr_remaining = 0;
+
+	for (i = 0; i < ARRAY_SIZE(types); i++) {
+		data->hdr.type = types[i];
+		data->hdr.version = XE_SRIOV_PACKET_SUPPORTED_VERSION;
+		data->hdr.size = 0;
+		KUNIT_ASSERT_EQ(test, -EINVAL, xe_sriov_packet_init_from_hdr(data));
+		KUNIT_ASSERT_EQ(test, -EINVAL,
+				xe_sriov_pf_migration_restore_produce(xe, TEST_VF, data));
+
+		/* A failed version check leaves a non-zero size without backing. */
+		data->hdr.version++;
+		data->hdr.size = sizeof(u32);
+		KUNIT_ASSERT_EQ(test, -EINVAL, xe_sriov_packet_init_from_hdr(data));
+		KUNIT_ASSERT_EQ(test, -EINVAL,
+				xe_sriov_pf_migration_restore_produce(xe, TEST_VF, data));
+	}
+
+	data->hdr.type = XE_SRIOV_PACKET_TYPE_TRAILER;
+	data->hdr.version = XE_SRIOV_PACKET_SUPPORTED_VERSION;
+	data->hdr.size = 0;
+	KUNIT_EXPECT_EQ(test, 0, xe_sriov_packet_init_from_hdr(data));
+	xe_sriov_packet_free(data);
+}
+
 static struct kunit_case sriov_packet_test_cases[] = {
 	KUNIT_CASE(test_descriptor_init),
+	KUNIT_CASE(test_restore_payload),
 	{}
 };
 
diff --git a/drivers/gpu/drm/xe/xe_sriov_packet.c b/drivers/gpu/drm/xe/xe_sriov_packet.c
index f50dc4e3a..b0cf258dc 100644
--- a/drivers/gpu/drm/xe/xe_sriov_packet.c
+++ b/drivers/gpu/drm/xe/xe_sriov_packet.c
@@ -126,7 +126,7 @@ static int pkt_init(struct xe_sriov_packet *data)
 		return -EINVAL;
 
 	if (data->hdr.size == 0)
-		return 0;
+		return data->hdr.type == XE_SRIOV_PACKET_TYPE_TRAILER ? 0 : -EINVAL;
 
 	if (pkt_needs_bo(data)) {
 		struct xe_bo *bo;
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
index 150a24111..91656d2db 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_migration.c
@@ -253,6 +253,10 @@ int xe_sriov_pf_migration_restore_produce(struct xe_device *xe, unsigned int vfi
 
 	xe_assert(xe, IS_SRIOV_PF(xe));
 
+	if (data->hdr.type != XE_SRIOV_PACKET_TYPE_TRAILER &&
+	    (!data->hdr.size || !data->vaddr))
+		return -EINVAL;
+
 	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_DESCRIPTOR)
 		return pf_handle_descriptor(xe, vfid, data);
 	if (data->hdr.type == XE_SRIOV_PACKET_TYPE_TRAILER)

base-commit: 8ec0a4d415ef6e1ec44edd2e3386f028e8182f7e
-- 
2.43.0

