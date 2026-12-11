Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAAA7606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 15:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=I6vu0mdd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AA8E10E373;
	Fri, 11 Dec 2026 15:17:30 +0000 (UTC)
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com
 [203.205.221.221])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34ECC10E0FC;
 Fri, 11 Dec 2026 15:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797002240; bh=kE9IeUyD+t8Ipma/FWz3/ZrvwBKwr7XR3/T+RbXLJB4=;
 h=From:To:Cc:Subject:Date;
 b=I6vu0mddshj4pfXXgVGPwhb4I2+rKOYDgLclCPx4EpdT05In0gygGqsIEk2Q1B67Z
 gC89+GuztoexRHVgaTnHZu+PCcGvmJSB4raJDbZrKGcXSwHlXqn/gS8KVxBYMtAcf+
 CIK/2yu3G86PF8v7RZgD9W+wiPA2ktomsMI9CKn8=
Received: from ThinkPad-T14 ([240e:428:9025:7fb5:e2ec:2bb4:b99:b9cc])
 by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
 id 4523A40E; Fri, 11 Dec 2026 23:17:18 +0800
X-QQ-mid: xmsmtpt1797002238tqlsh1udc
Message-ID: <tencent_B1D1FBC3322AC921FDC1642262E379ECCE05@qq.com>
X-QQ-XMAILINFO: Nx5J06Esz7r72N3IRIqU7A30QXR6nuweHUsCaSjlLVC0DevIbo1fgr9dAB+MwM
 liW/BpsixjldhWrmQ7mimh2+vSLUY8x0+/yRTu5dds7wg1juxgVyBjIxCZ2Oa/KFYl5t9R/VsJZQ
 iR3QOj/2rx6dD5rKhWIh+3kJ8TqgJGMMODsEWYd9ZpiUjaKAcRGkAlYm8R3JoafNWsGdaP3oIn1m
 +GsJaWGaO8jilqyzo/Ec7204gY+8kyBlvaDvRaUw8bOjKz5o/AiJg7yLhVgsCN9gKD0ID14BTUk0
 f2PKEjfyreNeAoZfO8i/QhbKSaM7b8uuSYPSoVleexTDsx/namgPGi6NPE+fP/vF8qLACspjxxiE
 cxjP7VsonetOPKEfC1CueaijhGYAo/V8wGV9PaCYZeT+nfQEws7QC4kgcPuIRRIzuCTZMqJ4Rigc
 8YElHfYRTOvHd/z/l3LlP/LQUnmv3ou2mKnQ3DWTN7IaOEO8iMXE4Re+sUR0/wmKNX9IGqSK/6Xu
 T6nZqEH4EbJssFcJGsNN2e+75rIZRHg1FpnJ1OQWUteDyjnbnCscO5o7KMrthbnM6WnTdUGIkY2P
 51I5Myfs6NaV9MTJawjPgsYxkgueFtjUNSRqOSEEMMxQIiR0IrIAF9QxNiyVw0tZR2P4d6QfVdcn
 l8KHdRyXuy7lSxXhLm7n78vtZUmTqX4FEiCGTKjN/eH9ywpshEL3jKB5BnOoeZ23SQrDpLrKYkuk
 UWfklPUsWpkFPxiSCY4Kep+TvyVYH80JqciaSINvguM1rOjx3j4IjEt0u0zvMMZCAWYsZy1Wy6XP
 MYzSCk76z0uHwdug20yxHZO18STtUiKpgnZpkTHnM4Cj+o6adeR2hQvUc2miiY8U3QUAvzDGA8QL
 A1l7sOfB8IIImjLiSx0VS9KUaygrdXLQPgal5anccKnTUnLf49p+Tmmu2bGcpq+78zTcodnvsakf
 Ogicp8X78/o3wF0ZPD/1zSMGP8C9o6E20QEVDl+5BW9IrXM2LEWt2CehwCQfx/Dc/4zWEsd7A=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v5 0/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP
Date: Fri, 11 Dec 2026 23:17:12 +0800
X-OQ-MSGID: <20261211151717.178036-1-fighters390@qq.com>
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

v5:
 - Add patch 5, following Ville's suggestion to flag connectors_changed
   instead of mode_changed for connectors using the AUX HDR interface.
 - Patch 4 now carries the Tested-by from Daniel Green. Patches 1-4 are
   otherwise unchanged from v4.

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
interface was already in use before the change. Patch 5 is compile-tested
only; I have not re-run the runtime test for v5.

Yitian Shao (5):
  drm/i915/dp: Drop LSPCON check from intel_dp_has_gamut_metadata_dip()
  drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP with TCON HDR support
  drm/i915/display: Check gamut metadata DIP support in LSPCON HDR
    detection
  drm/i915/dp: Always write the HDR content luminance
  drm/i915/display: Force a full modeset on HDR metadata change

 drivers/gpu/drm/i915/display/intel_atomic.c   | 18 +++++++++--
 drivers/gpu/drm/i915/display/intel_dp.c       | 32 ++++++++++++++++---
 .../drm/i915/display/intel_dp_aux_backlight.c |  8 +++--
 .../drm/i915/display/intel_dp_aux_backlight.h |  3 ++
 drivers/gpu/drm/i915/display/intel_lspcon.c   |  5 +++
 5 files changed, 57 insertions(+), 9 deletions(-)

-- 
2.53.0

