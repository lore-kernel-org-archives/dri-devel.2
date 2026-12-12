Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35133606A32C
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 09:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mhn.org header.i=@mhn.org header.a=rsa-sha256 header.s=default header.b=NWhL0/7P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8C1110E433;
	Sat, 12 Dec 2026 09:31:56 +0000 (UTC)
X-Greylist: delayed 335 seconds by postgrey-1.36 at gabe;
 Sat, 12 Dec 2026 09:26:50 UTC
Received: from out02.mxguardian.net (out02.mxguardian.net [67.202.9.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9641D10E433;
 Sat, 12 Dec 2026 09:26:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by out02.mxguardian.net (Postfix) with ESMTP id 5A39664BB7;
 Sat, 12 Dec 2026 09:21:14 +0000 (UTC)
X-MXG-Results: DI:6449; PI:0; C:C; S:0
Received: from smtp01.mxguardian.net ([172.16.1.26])
 by localhost (out02.mxguardian.net [172.16.2.140]) (MXG, port 10024)
 with ESMTP id 4O5hIAIqUtmi; Sat, 12 Dec 2026 09:21:13 +0000 (UTC)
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
 by smtp01.mxguardian.net (Postfix) with ESMTPS id A2A7760324;
 Sat, 12 Dec 2026 09:21:12 +0000 (UTC)
Received: from graham-precision.int.mhn.org (136-56-27-198.googlefiber.net
 [136.56.27.198] (may be forged)) (authenticated bits=0)
 by mhn.org (8.16.1/8.16.1) with ESMTPSA id 6BC9L27V3797649
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Sat, 12 Dec 2026 04:21:11 -0500
DKIM-Filter: OpenDKIM Filter v2.11.0 mhn.org 6BC9L27V3797649
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mhn.org; s=default;
 t=1797067272; bh=GvtxgcHvGp/sthxdpj2pKX2+hHWJRyAzPscQD3iklZ0=;
 h=From:To:Cc:Subject:Date:From;
 b=NWhL0/7PHlGz33yEmslAZLM6fDGFRGc9YD1n3UEuF6dI9QMwgocDqDuDnwblzq8Xa
 KdVAQaH+w4Q/gYC+CClZJSujYS7xL1XDz+GCZbvzQsyjrN0nULLuCukgVHicTtuebd
 m/c09CXnE80MqOhU3auzS4/eZwUVAY76Jaqp/d4s=
From: Graham Mainwaring <graham@mhn.org>
To: intel-gfx@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Tvrtko Ursulin <tvrtko.ursulin@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Graham Mainwaring <graham@mhn.org>
Subject: [PATCH 0/2] drm/i915/pps: Fix eDP probe after lid-closed docked boot
Date: Sat, 12 Dec 2026 04:20:44 -0500
Message-ID: <20261212092046.11598-1-graham@mhn.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sat, 12 Dec 2026 09:31:55 +0000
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Patch 1 validates the VBT choice and skips unusable sequencers in the
fallback scan. Patch 2 uses the existing 210 ms eDP power-up limit as
a minimum cold-probe wait when the VBT supplies no power-up delay.

I boot-tested both patches on the same drm-tip base, docked with the
lid closed. The external display initialized, and the built-in panel
rendered after opening the lid and remained usable after undocking.
Debug logs of the reproduction, patched drm-tip, and comparable boots
on the 7.2.11 kernel from Fedora 45 are here:

https://github.com/ghjm/kernel-patch-i915-pps/tree/main/logs

I also opened an issue here, which has additional context, system
information and discussion:

https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/18025

I used GPT-6.2-Sol to help analyze the logs, develop and port the
fixes, and draft the commit messages and this cover letter.

Thanks,
Graham

Graham Mainwaring (2):
  drm/i915/pps: Skip unusable sequencers during initial selection
  drm/i915/pps: Use the eDP power-up limit for cold AUX probing

 drivers/gpu/drm/i915/display/intel_pps.c | 33 +++++++++++++++---------
 1 file changed, 21 insertions(+), 12 deletions(-)


base-commit: 7d1d3796a8f238e6e4208dce03535189b2e6211e
--=20
2.56.1

