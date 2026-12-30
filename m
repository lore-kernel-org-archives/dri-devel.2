Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0CE606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ed6zvtp4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F9D010E3B9;
	Wed, 30 Dec 2026 08:36:14 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BEEE510E3B9;
 Wed, 30 Dec 2026 08:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=I2fVRMql8w2rvBlLDM792zI39k4NjsDT+EgKhye+dYk=;
 b=ed6zvtp4hOEyIPBtCo70iO48cq7BeQEsKnK/TrqnqH4rk/gunOkjdn5TMxOswG
 ewSgGnZaNe1lMvO+La5xntRX8gYQTj+47VEgzG36/OsixsDVkbLCsZcIFReHyoNP
 SuZQFuV2geGRUQWIEOsB0BYwjdYXFf9Kr9C6yUk6TipnI=
Received: from NUCI9.lan (unknown [])
 by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id
 _____wCHdTdYwjRrStl+Sg--.5551S2; 
 Wed, 30 Dec 2026 16:35:38 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org, 
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca, 
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 0/2] drm/msm: fixes for SM8250/Y700
Date: Wed, 30 Dec 2026 16:35:37 +0800
Message-ID: <179861973715.18696.8491065538009957949@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCHdTdYwjRrStl+Sg--.5551S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUcznQUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bqusms0wlrjUgAA3c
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is v3 of the River-authored drm/msm series. The v2 2/3 patch
("count the pending frame before kicking it off") is dropped: current
linux-next already has dpu_crtc_count_pending_frame() called before the
kickoff in both the clone and normal paths.

The remaining two patches are unchanged, apply to current linux-next and
pass checkpatch --strict.

River Zhou (2):
  drm/msm/dpu: delete timeout timer when encoder is not busy
  drm/atomic-helper: hold modeset locks while resetting modes during resume
---

