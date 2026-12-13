Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DE3606A336
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mhn.org header.i=@mhn.org header.a=rsa-sha256 header.s=default header.b=PluNqWrz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A11710F8C8;
	Mon, 14 Dec 2026 17:24:58 +0000 (UTC)
Received: from out01.mxguardian.net (out01.mxguardian.net [54.88.152.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7DC310EA09;
 Sun, 13 Dec 2026 01:41:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by out01.mxguardian.net (Postfix) with ESMTP id AEC6864C09;
 Sun, 13 Dec 2026 01:41:18 +0000 (UTC)
X-MXG-Results: DI:6449; PI:0; C:C; S:0
Received: from smtp01.mxguardian.net ([172.16.1.26])
 by localhost (out01.mxguardian.net [172.16.1.181]) (MXG, port 10024)
 with ESMTP id L_e1_AIqrJQU; Sun, 13 Dec 2026 01:41:17 +0000 (UTC)
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
Received: from mhn.org (mhn.org [52.14.61.233])
 by smtp01.mxguardian.net (Postfix) with ESMTPS id 18AC160324;
 Sun, 13 Dec 2026 01:41:16 +0000 (UTC)
Received: from graham-precision.int.mhn.org (136-56-27-198.googlefiber.net
 [136.56.27.198] (may be forged)) (authenticated bits=0)
 by mhn.org (8.16.1/8.16.1) with ESMTPSA id 6BD1f8dQ3951297
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Sat, 12 Dec 2026 20:41:15 -0500
DKIM-Filter: OpenDKIM Filter v2.11.0 mhn.org 6BD1f8dQ3951297
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mhn.org; s=default;
 t=1797126076; bh=wzQG6oVqRku/VimqBySKidMrgPiZer3sPy0qssuwja0=;
 h=From:To:Cc:Subject:Date:From;
 b=PluNqWrzkh9kDQQ9VoMzj5qC7HfFLev4vFtlDxYxZDvr8YaK1HXphsNusbG7KPD1t
 0wMM1KbgeNtgzdFEoEsYxbvQyp3ADo5lTe/CN+ETZns4+aL5MAvE7DxX2uFmp5tp2N
 DvHAyamh8nHZPTh9BEzazVfQOPKhJCj90zhcukD8=
From: Graham Mainwaring <graham@mhn.org>
To: intel-gfx@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tvrtko.ursulin@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Graham Mainwaring <graham@mhn.org>
Subject: [PATCH v2 0/2] drm/i915/pps: Fix eDP probe after lid-closed docked
 boot
Date: Sat, 12 Dec 2026 20:40:59 -0500
Message-ID: <20261213014101.9920-1-graham@mhn.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:24:51 +0000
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
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On my Dell Precision 5680 with a Dell WD25TB5 dock, booting with the
lid closed leaves the internal panel black after opening the lid and
undocking. Booting with the lid open initializes the panel normally.

I reproduced this on drm-tip at commit 7d1d3796a8f2 with drm.debug=3D0x1e=
.
i915 selects PPS 1 for DDI A, rejects it as unusable, and disables eDP.

After correcting PPS selection, the panel was detected and the backlight
came on, but the screen stayed black. A longer wait before the first AUX
access let i915 read the panel capabilities and train the link at 2.7
Gb/s per lane over two lanes.

Patch 1 skips unusable sequencers in the fallback scan and preserves
VDD cleanup for an unusable sequencer explicitly assigned by the VBT.
Patch 2 uses the existing 210 ms eDP power-up limit as a minimum wait
before cold AUX probing when the VBT supplies no power-up delay.

I boot-tested the v2 patches rebased onto drm-tip commit 28a267bdafae,
with the laptop docked and the lid closed. The external display
initialized, and the built-in panel rendered after opening the lid and
remained usable after undocking. With drm.debug=3D0x1e, the log shows
i915 selecting PPS 0, waiting 210 ms before reading DPCD over AUX, and
training eDP at 2.7 Gb/s per lane over two lanes. Link training also
succeeded after undocking and redocking.

Debug logs from unpatched drm-tip, both patched drm-tip tests, and
comparable Fedora 45 boots are here:

https://github.com/ghjm/kernel-patch-i915-pps/tree/main/logs

I also opened an issue here, which has additional context, system
information and discussion:

https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/18025

I used GPT-6.2-Sol to help analyze the logs, develop and port the
fixes, and draft the commit messages and this cover letter.

Thanks,

-Graham


Changes in v2:
- Limit PPS validity filtering to the fallback scan. Preserve the
  existing -ENODEV path and BIOS VDD cleanup for an unusable PPS
  explicitly assigned by the VBT.
- Add a Fixes tag to patch 1.
- Patch 2 is unchanged.

v1: https://lore.kernel.org/r/20261212092046.11598-1-graham@mhn.org

Graham Mainwaring (2):
  drm/i915/pps: Skip unusable sequencers in the fallback scan
  drm/i915/pps: Use the eDP power-up limit for cold AUX probing

 drivers/gpu/drm/i915/display/intel_pps.c | 28 +++++++++++++++---------
 1 file changed, 18 insertions(+), 10 deletions(-)


base-commit: 28a267bdafae334b83ffd9aed878725e8dd6a71a
--=20
2.56.1

