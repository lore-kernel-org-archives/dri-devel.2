Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B32160A381F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eSMNTRBU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 738EB10E0E1;
	Thu, 31 Dec 2026 01:15:22 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 86EEE10E0E1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 01:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1798679714;
 bh=kzyoFCYUNwbsMcCq0OEJxdy13Qc1IHAPGfYavnf9AiE=;
 h=From:Subject:Date:To:Cc:From;
 b=eSMNTRBUjN0d+9Sm5kHlRq330ghqdj1lGYDOcdYcj3O229v32xBP8p94dJ6yqZWNu
 SB67TQ5mrCnr3EgJLGkgwvYz5AKh9ApYC+S2Z9ihlDDuid4d8+znjA6OIqsotnuMAo
 NPeFeuXy85Ftd7PlF20yubokxNWRKTnHbuZNZimqK9ezoRbEgx14aSMjmgVYeGWXTr
 HhIO7X+rng5J4CbHJpTIPHY1bSajYvgmgT/UrcnsWljMLe+D78Uwhg83YhEd/zAJpK
 iJZ6DvWDi7VjbCeZDYccBJ0v2kNg5RlCyS3Xz4luqVSbJW50UCHYZMPOZ7P5Kii/IZ
 jfYYUXpuuDLpA==
Received: from localhost (unknown [100.64.0.241])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 (Authenticated sender: cristicc)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 951C417E04D0;
 Thu, 31 Dec 2026 02:15:14 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH 00/11] drm: Add HDMI Auto Low-Latency Mode (ALLM) support
Date: Thu, 31 Dec 2026 03:14:11 +0200
Message-Id: <20261231-hdmi21-allm-v1-0-e7318ba37732@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBBA0V+RWWui4xV+RSxapox4pUUk4t8Vy
 7O49wJHlslBGVxg6WDHy+whwwCaXs0dCW69ASPMJGIh+nZilEKN4ySMLrRO4yQ3uQRfrJYMn9+
 tqn+7XQ/UbO8C7vsBu9k1SW8AAAA=
X-Change-ID: 20261229-hdmi21-allm-fb9bb5347f71
To: Helge Deller <deller@gmx.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Daniel Stone <daniel.stone@collabora.com>, 
 Marius Vlad <marius.vlad@collabora.com>, kernel@collabora.com, 
 linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the HDMI Auto Low-Latency Mode (ALLM) to
the DRM HDMI connector framework, allowing the source to request the
sink's low-latency presentation mode, commonly labelled "Game Mode" on
TVs.

ALLM is signalled via the HDMI Forum Vendor Specific InfoFrame
(HF-VSIF), introduced in HDMI 2.0 and extended by HDMI 2.1.  Since the
HDMI infoframe library had no HF-VSIF support so far, the series starts
by adding the related pack, unpack and logging helpers.

Userspace controls ALLM via a new "allm_mode" connector property,
automatically attached by drmm_connector_hdmi_init() for controllers
supporting HDMI 2.0 or later.  The supported values are:

- "Auto" (default): follow Gaming VRR, as required by the HDMI 2.1 spec
- "Disabled": never signal ALLM; may be rejected while Gaming VRR is
  enabled
- "Enabled": always signal ALLM

ALLM is only signalled to sinks advertising support for it in their
EDID.  When enabled, the HF-VSIF replaces the legacy HDMI VSIF, hence
the AVI InfoFrame carries the equivalent CTA-861-G VIC for the HDMI 1.4b
4Kx2K modes, which cannot be identified via an HDMI VIC in that case.

Relation to other work
======================

The uAPI is modelled on the "allm_mode" property proposed for amdgpu
[1], but with different values and semantics: "Auto" follows the HDMI
2.1 Gaming VRR requirement rather than the content type hint, and no
separate "allm_capable" property is exposed, as sink support can be
determined from the EDID.

The "Auto" mode is meant to be coupled with HDMI Gaming VRR, i.e. the
VRR_EN signalling via the VTEM, as being introduced for drivers using
the HDMI state helper by the VRR target rate limiter series [2].  Until
such support lands, "Auto" doesn't signal ALLM and "Disabled" is never
rejected.

Although the ALLM bit was only defined in HDMI 2.1, it is carried by the
HF-VSIF introduced in HDMI 2.0.  Therefore, this series doesn't depend
on any of the FRL support patches [3].

Weston gained ALLM support via a dedicated merge request [4], which
allows enabling ALLM when the client sets the content type to game, i.e.
by configuring 'allm-mode=game-content-type'.  Additionally, it can be
forced to 'enabled' or 'disabled'.

Known limitations
=================

The HDMI state helper cannot update infoframes without a full modeset,
as drivers only reprogram them from their enable path.  Since userspace
doesn't expect "allm_mode" changes to require a modeset, the updated
HF-VSIF only reaches the sink on the next modeset, as it is already the
case for HDR output metadata changes.  The VTEM handling in [2] is
subject to the same limitation.

Patch series structure
======================

Patch 1 adds the HF-VSIF data structures and the init/check/pack helpers
to the HDMI infoframe library, routing the HDMI Forum OUI through the
generic vendor infoframe helpers.

Patch 2 adds a DRM helper to build an HF-VSIF from a display mode.

Patch 3 adds the "allm_mode" connector property, attached by
drmm_connector_hdmi_init() for HDMI 2.0+ controllers.

Patch 4 adds a helper to map the HDMI 1.4b 4Kx2K modes to their
equivalent CTA-861-G VICs.

Patch 5 resolves the ALLM state in the HDMI state helper and emits the
HF-VSIF accordingly, including the AVI VIC override.

Patches 6-7 extend the infoframe logging and unpacking helpers to handle
HF-VSIF, allowing e.g. HDMI receiver drivers to decode them.

Patches 8-11 add KUnit coverage for the HF-VSIF helpers, a 4K@60Hz EDID
with HDMI 1.4b VICs, ALLM and VRR, and tests for the ALLM handling and
AVI VIC override in the HDMI state helper and bridge connector.

Testing
=======

The series provides DRM KUnit tests, which include coverage for the new
HF-VSIF, ALLM and AVI VIC override.

I also validated this on my Radxa ROCK 5B (RK3588) board with an
ALLM-capable display, the Acer XV275K P3.  Unfortunately, the monitor
cannot show the current ALLM status via its OSD, nor does it provide any
sort of game mode indicator, so I resorted to edid-decode to check the
generated infoframe.

- Using modetest

This is a quick method to set the allm_mode property.  In the example
below, 86 is the connector ID and 2 is the 'Enabled' value of the DRM
property:

  $ modetest -M rockchip -w 86:allm_mode:2
  $ edid-decode -c -I /sys/kernel/debug/dri/1/HDMI-A-1/infoframes/hdmi

  edid-decode InfoFrame (hex):

  81 01 05 7d d8 5d c4 01 02

  ----------------

  HDMI InfoFrame Checksum: 0x7d

  Vendor-Specific InfoFrame (HDMI Forum), OUI C4-5D-D8
    Version: 1
    Length: 5
    Color Content Bits Per Component: No Indication
    Auto Low-Latency Mode: Yes

  ----------------

  edid-decode 1.33.0

  Vendor-Specific InfoFrame (HDMI Forum), OUI C4-5D-D8 conformity: PASS

- Using Weston

As mentioned above, the MR [4] exposes an 'allm-mode' setting that
allows controlling the related DRM property, e.g.:

  [output]
  allm-mode=enabled

Those patches are a bit outdated, though, and require a fixup [5] to
sync with the current allm_mode property values.

[1] https://lore.kernel.org/all/20260216164516.36803-26-tomasz.pakula.oficjalny@gmail.com/
[2] https://lore.kernel.org/all/20261105-vrr-limiter-uapi-v2-0-55f4215be2c2@collabora.com/
[3] https://lore.kernel.org/all/20261223-hdmi21-frl-v1-0-ec4c74878c2e@collabora.com/
[4] https://gitlab.freedesktop.org/wayland/weston/-/merge_requests/2189
[5] https://gitlab.freedesktop.org/cristicc/weston/-/commits/allm

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
Cristian Ciocaltea (11):
      video/hdmi: Add HDMI Forum Vendor Specific InfoFrame (HF-VSIF) support
      drm/edid: Add helper to build HF-VSIF from display mode
      drm/connector: Add allm_mode property for HDMI Auto Low-Latency Mode
      drm/edid: Add helper to map HDMI 1.4b 4Kx2K modes to CTA-861-G VIC
      drm/display/hdmi: Emit HF-VSIF when ALLM is enabled
      video/hdmi: Decode HF-VSIF in hdmi_infoframe_log()
      video/hdmi: Unpack HF-VSIF in hdmi_infoframe_unpack()
      drm/tests: Add KUnit tests for HF-VSIF helpers
      drm/tests: edid: Add 4K@60Hz EDID with HDMI 1.4b VICs, ALLM and VRR
      drm/tests: hdmi: Add ALLM and AVI VIC override coverage
      drm/tests: bridge: Check allm_mode property exposure on HDMI bridges

 Documentation/gpu/drm-kms.rst                      |   6 +
 drivers/gpu/drm/display/drm_hdmi_state_helper.c    | 104 ++++-
 drivers/gpu/drm/drm_atomic.c                       |   3 +
 drivers/gpu/drm/drm_atomic_uapi.c                  |   4 +
 drivers/gpu/drm/drm_connector.c                    | 117 +++++
 drivers/gpu/drm/drm_crtc_internal.h                |   2 +
 drivers/gpu/drm/drm_edid.c                         |  72 +++
 drivers/gpu/drm/tests/Makefile                     |   1 +
 drivers/gpu/drm/tests/drm_bridge_test.c            |  79 +++-
 drivers/gpu/drm/tests/drm_hdmi_infoframe_test.c    | 353 ++++++++++++++
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 482 +++++++++++++++++++
 drivers/gpu/drm/tests/drm_kunit_edid.c             | 142 ++++++
 drivers/gpu/drm/tests/drm_kunit_edid.h             |   1 +
 drivers/video/hdmi.c                               | 510 ++++++++++++++++++---
 include/drm/drm_connector.h                        |  49 ++
 include/drm/drm_edid.h                             |   6 +
 include/linux/hdmi.h                               |  88 ++++
 17 files changed, 1959 insertions(+), 60 deletions(-)
---
base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
change-id: 20261229-hdmi21-allm-fb9bb5347f71

