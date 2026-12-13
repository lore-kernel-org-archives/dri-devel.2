Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8CF2606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=jhvc.com header.i=@jhvc.com header.a=rsa-sha256 header.s=key1 header.b=J5YBSXYS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2AA210F892;
	Mon, 14 Dec 2026 17:24:20 +0000 (UTC)
Received: from io.pong.be (io.pong.be [5.161.177.62])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4652710E123;
 Sun, 13 Dec 2026 23:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=jhvc.com;
 s=key1; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
 To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive;
 bh=5FYKcmZqOk4dfI9SBZH0fcAXcb2ZkT1QW2oDfXWBNwY=; b=J5YBSXYS5v4LgMcTYrBN+QCbWQ
 rFlndlPsIM+NaebXfvBClMzODAF7Lh7pV3GzyTOtRKeINkSM5DMQNg09SmnkSUPSkVhJM+bhbSpyx
 mNalyVi1uSQXvapriyoivvRoGD0wWU/vJHXBYXr63eG31Qw4vihz4FoK24D370GmXtrdYEsFRbI6/
 7UWV5sqb/vPyfIGpTGg8t4ueXsGyAS2PYRVxvkGu8tGqLEgTC9autAYMoX5lbX1wLcDKjbxEiQUmb
 HN+fJe5xao/eUuWWmjTonYI3tb4biQNxx2ssuquGyx8F8gPk7xBX3NVFuPUWVpCTjy8NruJMT2Jhz
 /sVjY5IQ==;
Received: (helo=countzero) by io.pong.be with esmtpsa
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
 (Exim 4.98.2) (envelope-from <ward@jhvc.com>)
 id 1xctCQ-00000004gx2-4AK4; Sun, 13 Dec 2026 23:41:51 +0000
From: Ward Vandewege <ward@jhvc.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org, suraj.kandpal@intel.com,
 alan.previn.teres.alexis@intel.com, daniele.ceraolospurio@intel.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, uma.shankar@intel.com, Ward Vandewege <ward@jhvc.com>
Subject: [PATCH] drm/i915/gsc: zero MTL HECI header before emitting command
Date: Sun, 13 Dec 2026 18:41:42 -0500
Message-ID: <20261213234142.9060-1-ward@jhvc.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-kernel: by mail.pong.be: No match
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unlike xe_gsc_emit_header(), intel_gsc_uc_heci_cmd_emit_mtl_header()
does not zero struct intel_gsc_mtl_header before populating fields,
leaving gsc_message_handle, flags, and status untouched.

intel_huc_fw_auth_via_gsccs() reuses huc->heci_pkt without memsetting
the header beforehand (since commit 08872cb13a71 ("drm/i915/mtl/huc:
auth HuC via GSC")). When HuC auth receives GSC_OUTFLAG_MSG_PENDING on
initial boot, msg_in->header.gsc_message_handle retains the handle from
that session. If GSC firmware is reloaded across S3 resume, submitting
the new HuC auth request with that stale handle causes GSC to reject the
packet with a 36-byte error reply ("invalid GSC reply length 36
[expected 52]", -EPROTO).

Zero *header in intel_gsc_uc_heci_cmd_emit_mtl_header(), matching
xe_gsc_emit_header(). All five callers in i915 were audited
(i915_hdcp_gsc.c, intel_pxp_gsccs.c, intel_gsc_fw.c, intel_gsc_proxy.c,
and intel_huc_fw.c): none pre-populate fields in *header before calling
intel_gsc_uc_heci_cmd_emit_mtl_header() (intel_pxp_gsccs.c sets
flags/gsc_message_handle afterward, and intel_huc_fw.c sets
gsc_message_handle inside its retry loop).

Fixes: 18fd7f8aaedf ("drm/i915/mtl: Add function to send command to GSC CS")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/18084
Signed-off-by: Ward Vandewege <ward@jhvc.com>
---
Tested on drm-tip (01d648a3f72a) on a Meteor Lake-P laptop (8086:7d55,
NovaCustom V56, Dasharo v1.0.1) across two consecutive S3 cycles, restoring
post-S3 HuC authentication via GSC ("HuC: authenticated for all workloads")
without -EPROTO.

Note: An AI coding assistant was used to assist with source analysis and
drafting; all drm-tip builds, S3 cycles, and hardware measurements were
run and verified on physical hardware by the author.

 drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
index dabb870dcdb1..c9232dee1f82 100644
--- a/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
+++ b/drivers/gpu/drm/i915/gt/uc/intel_gsc_uc_heci_cmd_submit.c
@@ -115,6 +115,8 @@ void intel_gsc_uc_heci_cmd_emit_mtl_header(struct intel_gsc_mtl_header *header,
 	if (host_session_id && heci_client_id == HECI_MEADDRESS_PXP)
 		host_session_id |= HOST_SESSION_PXP_SINGLE;
 
+	memset(header, 0, sizeof(*header));
+
 	header->validity_marker = GSC_HECI_VALIDITY_MARKER;
 	header->heci_client_id = heci_client_id;
 	header->host_session_handle = host_session_id;
-- 
2.47.3

