Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C813606A335
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 08:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=N3oikWLo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81E5110E68A;
	Wed, 30 Dec 2026 08:52:28 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D9A910E5B0;
 Wed, 30 Dec 2026 08:52:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=B1efq6mlSEjZFeulWO5Y/peMAEOtrq6+X29uLvJ4BaI=;
 b=N3oikWLonPDtTywt3XtC2IigWOg76G/70YYQsZElMjorg59SWi42amxYIHTqSs
 lVgtfrftBm+jIRP9hOTsMdq6HWuVvn4KJ+/AOxUc6L/EUE8IubO+LePKwaLbR0Tb
 0QBRwAVTMiaFXLuYZJSOsB53ySHBS299tqXLEBNPhnPbQ=
Received: from NUCI9.lan (unknown [])
 by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id
 _____wD33yEWxjRrkA9hSQ--.8569S2; 
 Wed, 30 Dec 2026 16:51:35 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org, 
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca, 
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, jun.nie@linaro.org,
 dmitry.baryshkov@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] drm/msm/dpu: delete timeout timer when encoder is
 not busy
Date: Wed, 30 Dec 2026 16:51:34 +0800
Message-ID: <179862069431.4840.2544611014450683415@163.com>
In-Reply-To: <179861973820.18696.1014062924003890661@163.com>
References: <179861973820.18696.1014062924003890661@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD33yEWxjRrkA9hSQ--.8569S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUzFApUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6xeeoms0xheJPwAA34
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

Hi all,

I'm withdrawing this v3 1/2 patch. It duplicates Jun Nie's patch
"drm/msm/dpu: delete timeout timer when encoder is not busy" posted in
September 2026. Dmitry's review of that patch already explained why the
non-atomic timer_delete approach is not correct and suggested always
deleting the timer in dpu_encoder_virt_atomic_disable() and removing
frame_done_timeout_ms. I'll leave that fix to Jun Nie and Dmitry.

The independent drm_atomic_helper patch from this series is being resent
separately as v4 1/1.

Thanks,
River

