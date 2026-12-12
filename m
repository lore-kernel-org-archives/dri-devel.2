Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098EB606A31A
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 05:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=A4HVbd1v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BD51910E42A;
	Sat, 12 Dec 2026 05:20:57 +0000 (UTC)
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com
 [203.205.221.191])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 41EAD10E2EA;
 Sat, 12 Dec 2026 05:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1797052841; bh=j58fK88QcKVu5Or5AFR/AIqM2vjbywuzv6qW5Er3RVo=;
 h=From:To:Cc:Subject:Date;
 b=A4HVbd1v3fscIBvZJx+L9MjL7LeOFOTdiS82JaodTjqD1+nlgqWACswi+f0dBd5/h
 dDeGkq0C0IkYYLquQGxciUyw9FQoXUrJGmcZ4b7OQzTLrVTT7h8v5Fq+1UqrlMi/0d
 6UmeJj3U3rXfqZdFukT+mzdcpDdj5UQxYqqPK3vk=
Received: from ThinkPad-T14.mshome.net ([36.106.249.122])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 5279E085; Sat, 12 Dec 2026 13:20:39 +0800
X-QQ-mid: xmsmtpt1797052839teq8rq6xl
Message-ID: <tencent_9DB7E7ACBB33EF26CBDAA4FAF40293F48807@qq.com>
X-QQ-XMAILINFO: MVrhzCz4YLrfg8UDjgNty5LsrmSzqkcZ/1ncWI0iYNGUys435/aVHixfca35RL
 Aa0hGHp0bRKvAiR5CazyQlX7DDA/oLbroBzwUiCkrOylAjVTsFA47nFtRWnf1/+KQa8YBwJJJfx9
 iw6V+lgFxG53U5r1z/zCzpHtNwSIvDvNGmyrv+ruQv+D5rPMFwAsAi9FgXuHZGx0DcmZHlgnGt5k
 LNXpvX1GGCk9j1cXD3l1key+yIasvVmUtyKWTIWKqDqfPYVKOiFAeoEPuqdD/+anI8ui1jFkGwfV
 S/WujqrCA5oNons1ezf/k2JLzIWxUpCdwDbIemW7QOm5tN0sXmriIBVCXL2NhJGgrikK7xp6ivR1
 sd79pKkQWUkmbMU7A1IA+ao+dEFZo5ZIzgEukmkIXd0vJJ9dzQYm+/EbaNPi7+Uk2JS6t6j75v7s
 AXjCyZd0f9P+GVuIgmF8DkdgMesz+UFruTsGE79hrTUOZzcU2AHrryLyLZjYtD9hwpUqiMHu54NJ
 kzOhOcCO1IY7ygxSiM+2s7v/rmi+mVUSSOjGJyVZT7X/IRhZ8sK54CbwIQ+r7H6kPi9gePvB8fz+
 UlXkxKECJeQ0Kzv7yeeChVQJ5KqnTfqw17jqABOXKK3nti0SoDTLWkeSGd88oCJQ2ToDqV1Q4hGR
 u0WJsyXG8cinfi9lEHb7bip7QGDtKfwork/qNVyd7FRX12sH47b1UdknRPJJjQQpA3iftiRIEQta
 ecQQlBlMJc8my9tlMhgmUHM7ktpg4FNWoK6m1RTLUL8SVkvk4Xb6Vx0snSDUkUVn62gFjyXw59fw
 xZL5JR4L2RbAgZTEf7gYflX7vxppohlIxwSJpun7x709+AXKNxOr6fzwt0GLv7vVEN98cCXrw9SX
 GsS9q4o3LL78hs6pHy3DxAtwJmpNWMtedv77eQ3wjZ69Lq0J4O3UhEXOZR8R7s/oTF8SIVdqh72Q
 Xmueardx6ursW/nRcodZWzfWBoNTmObF6wW91kSqaLRjso+vjVj7znnY6a+HdirLAGoYcFAYKrLc
 IUARwiA+gnT9iLRiZU
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Yitian Shao <fighters390@qq.com>
To: intel-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [PATCH v6 0/5] drm/i915/dp: Attach HDR_OUTPUT_METADATA on eDP
Date: Sat, 12 Dec 2026 13:20:34 +0800
X-OQ-MSGID: <20261212052039.217059-1-fighters390@qq.com>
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

