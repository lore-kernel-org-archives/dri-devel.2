Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F656606A685
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=mhn.org header.i=@mhn.org header.a=rsa-sha256 header.s=default header.b=cKuzEywz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB24410F8BA;
	Mon, 14 Dec 2026 17:24:54 +0000 (UTC)
Received: from out02.mxguardian.net (out02.mxguardian.net [67.202.9.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8DFC10E4FD;
 Mon, 14 Dec 2026 04:10:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by out02.mxguardian.net (Postfix) with ESMTP id B554364BA8;
 Mon, 14 Dec 2026 04:10:09 +0000 (UTC)
X-MXG-Results: DI:6449; PI:0; C:C; S:0
Received: from smtp01.mxguardian.net ([172.16.1.26])
 by localhost (out02.mxguardian.net [172.16.2.140]) (MXG, port 10024)
 with ESMTP id A6pVxAIrPgrA; Mon, 14 Dec 2026 04:10:08 +0000 (UTC)
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
X-MXG-Auth: 52.14.61.233
Received: from mhn.org (mhn.org [52.14.61.233])
 by smtp01.mxguardian.net (Postfix) with ESMTPS id 37ADA60AC3;
 Mon, 14 Dec 2026 04:10:08 +0000 (UTC)
Received: from graham-precision.int.mhn.org (136-56-27-198.googlefiber.net
 [136.56.27.198] (may be forged)) (authenticated bits=0)
 by mhn.org (8.16.1/8.16.1) with ESMTPSA id 6BE49uid013350
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
 Sun, 13 Dec 2026 23:10:07 -0500
DKIM-Filter: OpenDKIM Filter v2.11.0 mhn.org 6BE49uid013350
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mhn.org; s=default;
 t=1797221407; bh=xQjxZeT8jIaXVCnQhhSNXK19Sz8+KbDv+4eAmjPFdxg=;
 h=From:To:Cc:Subject:Date:From;
 b=cKuzEywz33TeCJ/9aQrShnVUbzfFFBNLgkMEjVEnziL6z6uPNVmxDWCj8501nIzSQ
 pHJrlhLBkYtLb5GEUe4bmvDGxsE0fgkX6u57xicKPzbtZGoJizeLcmuANdcViIvINy
 HnvBcMVVYHMi1CStfvmxyvG2Bfdk3c7/eRdwExME=
From: Graham Mainwaring <graham@mhn.org>
To: intel-gfx@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, Uma Shankar <uma.shankar@intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Graham Mainwaring <graham@mhn.org>
Subject: [PATCH v3 0/2] drm/i915/pps: Fix eDP probe after lid-closed docked
 boot
Date: Sun, 13 Dec 2026 23:09:51 -0500
Message-ID: <20261214040953.12934-1-graham@mhn.org>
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

Patch 1 prefers usable, unowned sequencers during the fallback scan.
If only an unusable sequencer is free, i915 selects it so the existing
-ENODEV path can turn off VDD left on by the BIOS. Patch 2 uses the
existing 210 ms eDP power-up limit as a minimum wait before cold AUX
probing when the VBT supplies no power-up delay.

I boot-tested v3 on drm-tip at 28a267bdafae, docked with the lid
closed. DDI A selected PPS 0 and waited 210 ms before reading DPCD.
The internal link trained at 2.7 Gb/s per lane over two lanes before
undocking, after undocking, and after redocking.

DDI B had an initial assignment of PPS 1 and i915 cleared BIOS VDD
on that sequencer. I tested the new last-resort fallback in a local
harness with simulated PPS states. With PPS 0 in use and PPS 1 free
but unusable, the code selected PPS 1 and returned -ENODEV. With both
sequencers in use it returned -EBUSY.

Debug logs from drm-tip and Fedora 45 boots are here:

https://github.com/ghjm/kernel-patch-i915-pps/tree/main/logs

I also opened an issue here, which has additional context, system
information and discussion:

https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/18025

I used OpenAI Codex to help analyze the logs, develop and test the
fixes, and draft the commit messages and this cover letter.

Thanks,

-Graham

Changes in v3:
- Preserve BIOS VDD cleanup when the fallback scan finds only an
  unusable sequencer free, as pointed out by Sashiko.
- Patch 2 is unchanged.

v2: https://lore.kernel.org/r/20261213014101.9920-1-graham@mhn.org

Changes in v2:
- Limit PPS validity filtering to the fallback scan. Preserve the
  existing -ENODEV path and BIOS VDD cleanup for an unusable PPS
  explicitly assigned by the VBT.
- Add a Fixes tag to patch 1.
- Patch 2 is unchanged.

v1: https://lore.kernel.org/r/20261212092046.11598-1-graham@mhn.org

Graham Mainwaring (2):
  drm/i915/pps: Prefer usable sequencers in the fallback scan
  drm/i915/pps: Use the eDP power-up limit for cold AUX probing

 drivers/gpu/drm/i915/display/intel_pps.c | 39 +++++++++++++++---------
 1 file changed, 25 insertions(+), 14 deletions(-)


base-commit: 28a267bdafae334b83ffd9aed878725e8dd6a71a
--=20
2.56.1

