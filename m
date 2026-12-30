Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A645B606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lmb/+clJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BDF610EA5F;
	Wed, 30 Dec 2026 08:53:34 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 213E310EA11;
 Wed, 30 Dec 2026 08:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=Bz1Mo3JS50lW9oaH+9b4rC1xzXF5hQYjpvHrc3390JU=;
 b=lmb/+clJKKcCEYL08cuzSAxoy4PQpuPVUC2qEt2pqgwsMVol4RafKbBNyboBVm
 RTKK/dvqf/NC186umMl6OoTsA2cKtbhD26+tJTnSX7+61ezLdZdeQQYdy2mhPx8C
 WKVojG3D0ghUFWBdHDVUDf2xyV4AZO9GS72AyDNJ/O5pU=
Received: from NUCI9.lan (unknown [])
 by gzsmtp3 (Coremail) with SMTP id PigvCgD3ZS9jxjRrgInuOw--.58131S2;
 Wed, 30 Dec 2026 16:52:52 +0800 (CST)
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
Subject: [PATCH v5 0/1] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:52:51 +0800
Message-ID: <179862077168.10052.14401117456112254056@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PigvCgD3ZS9jxjRrgInuOw--.58131S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XFy7CrW5Kw1fWF15trW5ZFb_yoWfKFc_Wr
 yDCFWDKw4rtr48Kan3KrsFqa4xKw17Wwn5Wws7Xay3XFyDJFsxGan3tr9a9r97XFWSyayU
 GFyqqwn3CwnxujkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
 9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnf9N3UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wSytms0xmSXagAA3r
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

This is v5 of the remaining drm_atomic_helper patch. v4 was sent before
sashiko-bot's review of the v3 2/2 arrived; that review found two low
issues: a missing Fixes trailer and an outdated kernel-doc locking order.

v5 adds:

  Fixes: 1494276000db ("drm/atomic-helper: Implement subsystem-level suspend/=
resume")

and updates the kernel-doc above drm_atomic_helper_resume() to state that
the helper grabs the modeset locks first, then calls
drm_mode_config_reset(), then commits the state. The code change is
otherwise the same as v4.

The v3 1/2 "delete timeout timer when encoder is not busy" patch remains
withdrawn; it duplicates Jun Nie's September 2026 patch and Dmitry
Baryshkov's review indicated that approach is incorrect. That work is left
to Jun Nie/Dmitry.

The patch applies to current linux-next and passes checkpatch --strict.

River Zhou (1):
  drm/atomic-helper: hold modeset locks while resetting modes during resume
---

