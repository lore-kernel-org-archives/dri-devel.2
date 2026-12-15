Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90DE606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xFlNtwZA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E7A210EC24;
	Tue, 15 Dec 2026 14:28:01 +0000 (UTC)
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com
 [203.205.221.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7AC6010FF7D;
 Tue, 15 Dec 2026 14:27:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797344870; bh=DO7nHJpGmNkXjHxOcCULZPggMzuPYkpwhVUxGZ7wuUQ=;
 h=From:To:Cc:Subject:Date;
 b=xFlNtwZANSkggPaqjE9wMVsQwBG8f98osQdHyAPRfMFhTpGHXVnrJdogzgmcVGWa2
 ZMGE+j21edUpk0UcN6+Y0JuA+p7aeE6rqE8DbNoCbsRTApiwFhqMPHJIWhro48kM4c
 G2QXVO2pJeIIshS3B4CDAZNY/6hf6uAIPPfXRDhU=
Received: from ThinkPad-T14 ([180.212.159.248])
 by newxmesmtplogicsvrszc43-0.qq.com (NewEsmtp) with SMTP
 id 6F107243; Tue, 15 Dec 2026 22:27:49 +0800
X-QQ-mid: xmsmtpt1797344869tvoc8zc0n
Message-ID: <tencent_0D88FBE79A3B406F2ACB87A487F43E93D707@qq.com>
X-QQ-XMAILINFO: Od8VqZhFMB3NGBQJ2LCjnqEWAChBtnmNyUOn0SayifTJf7PjaDSRC19VuTRxQ/
 vAan4Dto/s4ssPpjKoUMgJP08BV5Q0TA+8V4agcni1Tb4i2JHpUV56jjBzuPyr7SGDX8HswCVSOL
 bgCBDHLP2JrYR/fm50AQBYO9yemw23EzU/BxzzoJFtrfdQNaKLBQ3pAeyKffnsONPXDJVkv/HRAb
 EYGhAVmgIpyk4Eoxt22MTtfnK1oMr6Os8h1w3erXZviN3ehKJwkTpT4AbGvmpL2vXTbJCH/u0ol4
 5tP5Mdl8hsO9ahaAM3Y6Ay3lLLo3tr6tWaVknUQu0zkmLBPw3Z+E73RQfdcUkPg4dn++ehn0Yd5l
 lBeicEVDV9zT3g0tg8bMmvkoH+jViMEMg9jDilxyLMJyI2qrg1+n8UMlwCfePS0EOdf6yOKBm2Cc
 JqicbjTAzXfK+RsITFVnJM3jpJV/+7SzoDaOMnYC+NW+QBdtlDQ1Lhm/TUkYdHiZFbqPGTazM+dY
 UdwIp5VWo6LO1qD49eZM+LzY4EeThadK9JA1AHlhZmlnUbhv+ykwMM5xpjBx0X2iR1VRs3SL0Oyf
 NNECJif6GIKraacjGMt4TYKt6hxW6ezIvekuSVsIw9RSBUFInr17HhnrPSUbbCRkHYABNISS1+U3
 2vtwV19vK9s+U1uDVUG3XGzDF0ExvyNnYP4iCuvbhWoT2bsBb7Wj7ShqZOuq8WJIS5hU7Tl1Z6Zk
 QYw2b1zCkau4UrTnxX2KOaLmj9dB7HDSrDAe4/t9gVjHhGJH8egksSZHn4ENJGyM67CyUCD/+tfP
 338Zw17cPSmA7XW6eSMVk21YRiZGpFxvO38MmNgAC2WJdprLWaHXMAplCYJmGmvar6kjpxYizd4Q
 Wnv3lCkPIFGQV3iaSPSX4sixR50kMX2ivY32IGeOH5k9tr+GlwnR3TOxaAcaUxNTacicBTPpcxY0
 I5CUtAPTGiFMyLiupNDwFFFRchkosV4dAfdpBRlL7v0hJttc+yKxiRpISHg1rX3/G7Q7pIkp8QD+
 gz/HmA8g==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v7 0/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP
Date: Tue, 15 Dec 2026 22:27:48 +0800
X-OQ-MSGID: <20261215142748.193004-1-fighters390@qq.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series makes HDR work on pre-ICL eDP panels that decode the metadata
through the Intel AUX HDR interface instead of a gamut metadata DIP.

Patch 1 removes the LSPCON check from intel_dp_has_gamut_metadata_dip(),
which made the helper answer the wrong question.

Patch 2 attaches HDR_OUTPUT_METADATA on eDP when the panel's TCON advertises
PQ decoding, and skips the infoframe when no DIP is available.

Patch 3 refuses HDR support on an LSPCON whose port cannot transmit the
gamut metadata DIP.

Patch 4 writes the content luminance unconditionally.

Patch 5 makes a metadata change force a full modeset on connectors that use
the AUX HDR interface, instead of relying on mode_changed, which
intel_crtc_check_fastset() clears again for a metadata-only change. This is
the fastset issue Ville described: the AUX HDR interface also sets up the PQ
decode and the segmented backlight, so the TCON has to be reprogrammed even
when nothing else in the mode changes.

v7:
 - Fix the threading: the patches now reply to this cover letter. The
   previous version was sent through a mail provider that rewrites the
   Message-ID header, so the In-Reply-To of the patches pointed at an ID
   that did not exist as delivered. The patches are now sent in a second
   pass with an explicit --in-reply-to pointing at the delivered cover
   letter.
 - Patch 2: require the backlight to be present in
   intel_dp_aux_is_hdr_backlight(), so the HDR metadata property is not
   attached when intel_backlight_enable() would bail out and leave the TCON
   unprogrammed. Reported by Sashiko. The Reviewed-by is kept since this
   only adds a guard; Ville, please drop it if you would rather re-check.
 - Patch 4: add the Fixes tag for b0944c983d27. Suggested by Sashiko.
 - Patch 5: add the Fixes tag for 82ab75c4520c. Suggested by Sashiko.

v6:
 - Rebased onto current drm-intel-next. Fi.CI could not apply v5: patch 2
   still expected the old include block in intel_dp.c, and patch 3 the
   drm_dp_dpcd_read() based intel_lspcon_detect_hdr_capability(). Only the
   context changed, the patches themselves are identical to v5.

v5:
 - Add patch 5, following Ville's suggestion to flag connectors_changed
   instead of mode_changed for connectors using the AUX HDR interface.
 - Patch 4 carries the Tested-by from Daniel Green.

v4:
 - Reword the patch 1 commit message: the gamut metadata DIP exists
   regardless of LSPCON; lspcon_write_infoframe() uses the same DIP.
 - Patch 4 drops the luminance check instead of inverting it, since
   INTEL_EDP_HDR_TCON_SDP_OVERRIDE_AUX already selects which value the
   TCON uses.
 - Added the Reviewed-by tags.

v3:
 - Drop the LSPCON check from intel_dp_has_gamut_metadata_dip() and move it
   to intel_dp_add_properties().
 - Fold the checks into intel_dp_hdr_metadata_supported().
 - Add the LSPCON DIP check as a separate patch.

v2:
 - Do not skip the infoframe on LSPCON.
 - Only attach the property when the Intel AUX HDR backlight interface is in
   use, to avoid reading the untagged union.

Testing: CometLake-U (Gen9.5) laptop with a 3840x2160 10bpc eDP panel that
advertises BT2020 + ST2084. With patches 1-4 applied the connector exposes
HDR_OUTPUT_METADATA, GNOME 50 offers the HDR switch, the DP Colorspace
property switches to BT2020_RGB with eotf PQ, and a 4K HDR10 HEVC file plays
with VA-API while the output stays in BT2020/PQ. The TCON HDR backlight
interface was already in use before the change. v6 passed i915.CI.BAT and
i915.CI.Full. Patch 5 is compile-tested only; I have not re-run the runtime
test for the patches 2 and 5 changes in v7.

Yitian Shao (5):
  drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
  drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
  drm/i915/display: Check gamut metadata DIP support in LSPCON HDR
    detection
  drm/i915/dp: Always write the HDR content luminance
  drm/i915/display: Force a full modeset on HDR metadata change

 drivers/gpu/drm/i915/display/intel_atomic.c   | 18 +++++++++--
 drivers/gpu/drm/i915/display/intel_dp.c       | 32 ++++++++++++++++---
 .../drm/i915/display/intel_dp_aux_backlight.c |  9 ++++--
 .../drm/i915/display/intel_dp_aux_backlight.h |  3 ++
 drivers/gpu/drm/i915/display/intel_lspcon.c   |  5 +++
 5 files changed, 58 insertions(+), 9 deletions(-)

-- 
2.53.0

