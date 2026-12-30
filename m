Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0C5606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jEnytOqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 647BE10E0F0;
	Wed, 30 Dec 2026 10:23:41 +0000 (UTC)
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A7F410E0F0
 for <dri-devel@lists.freedesktop.org>; Wed, 30 Dec 2026 10:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
 s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
 MIME-Version; bh=aqEtSi8kd5mxWojFxXr+T420TZbIkU9Oo1xzXMKOqbg=;
 b=jEnytOqYfHcSZhJlRNOkGzFXE0Nz0JkXX2neCExCccNtigUVdBRsalz0iupxbl
 U4NRxLr3BOaEUDnyVr8UizbA7RDj4r9IE0bBiWWq7wSbidvXu5c2I9OMOzi8eDYE
 EeKNaqWFsz/KhUsWjUPcqwYgW/bGHKlKQlGHsE48zrIDo=
Received: from NUCI9.lan (unknown [])
 by gzsmtp2 (Coremail) with SMTP id PSgvCgDX1RyM2zRrENHQNw--.62503S2;
 Wed, 30 Dec 2026 18:23:09 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: lujianhua000@gmail.com
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, i@seaslug.moe
Subject: Re: [PATCH v2 0/1] drm/panel: Novatek NT36523 support for Lenovo Y700
Date: Wed, 30 Dec 2026 18:23:08 +0800
Message-ID: <179862618836.11132.4988650397676175413@163.com>
In-Reply-To: <river-v2-02-drm-panel-cover-20261228@163.com>
References: <river-v2-02-drm-panel-cover-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PSgvCgDX1RyM2zRrENHQNw--.62503S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
 VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUOeHqDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6w0CBms02401QQAA3f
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

I am withdrawing this v2 series from upstream review. The patch depends on
the unmerged Novatek NT36523 panel base support authored by Jiekai He
(ShioUmiusi), who will handle the upstream submission of that base work
himself. I will not submit, re-author, or take over those base patches.

I will hold this follow-up and rework and validate it against the
appropriate upstream baseline once the base panel support is available.
Sorry for the noise.

Thanks,
River Zhou

