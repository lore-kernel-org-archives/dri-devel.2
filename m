Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A86606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 16:31:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kP8QkkBQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B34858825B;
	Tue, 29 Dec 2026 16:31:50 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8086C10F808
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:31:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A734D4E41B27
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 16:31:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6558C60772;
 Tue, 29 Dec 2026 16:31:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7A16C11550051; Tue, 29 Dec 2026 17:31:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1798561902; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=YodS3Ah3l4ODk/NOle5Ywrt4Twd+DRgDFVeVRJtxXXQ=;
 b=kP8QkkBQxIa4BL9MOpi9xQ3idp+eZd0vG7cCkQPK1+Ft8E/g4lgLK6rd0Ne7MJ+zFuV89P
 ZiQVytr21OKU98P9WGxHH4KOCWibVWEU2jC9A5Iaa8MCKgRS0QIyQbpuv1nhLptJobdJNb
 SAiMWSeflLHMO51sRPhKKNgtVXWts3/vyIDx5gT9T21d6aDn8qOamGEAvG908qBYlzXZ9k
 sqZxiJt1tV45a3ZEQZOsDXgmWS5UQbWI505FZeu6MY8lrpDVw2fvd7HbpBMlrG3rkwYt5C
 dYlbYXiP2zbzud+Gbkco6pSyr6rOc6Fu+B/77uAr4hHPVMyaq2ZdbdpWVECPGA==
Message-ID: <e4e6f112-5241-4248-9fdb-120c4e7fd0c1@bootlin.com>
Date: Tue, 29 Dec 2026 17:31:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] drm/vkms: add XRGB2101010 support
To: Valentin Porumb <qvalentin@outlook.com>
Cc: "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
References: <AMBPR09MB8998078356FC7E3E7D91BCAC48AE21A@AMBPR09MB899807.eurprd09.prod.outlook.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <AMBPR09MB8998078356FC7E3E7D91BCAC48AE21A@AMBPR09MB899807.eurprd09.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 29/12/2026 à 16:39, Valentin Porumb a écrit :
> Hi VKMS maintainers,
> 
> I'm a student looking for a small kernel project and would like to add DRM_FORMAT_XRGB2101010 support to VKMS planes and writeback. I noticed IGT skips the kms_writeback XRGB2101010 subtests because the format isn't supported, and the VKMS TODO lists additional buffer formats as a good starting point.
> 
> I also saw the XRGB2101010 patch in the 2024 writeback series. Is that still something you want revived, or is there a reason it wasn't merged? I'm happy to rebase it against current code and test with IGT under QEMU.

I think you speak about my series [1]? It was not merged because nobody 
reviewed it :)

There were 3 patches:
PATCH 1/3 => it was a tiny performance improvement (less indirection, 
≈5-10%, it need to be measured again if you use it)
PATCH 2/3 => it is not strictly needed to implement XRGB2101010, but 
IMO, like the read path, the macro system really avoid code duplication 
and make it easier to implement new formats
PATCH 3/3 => the format support itself

If you want to work on it, you can either:
- just submit the patch to add the format
- rebase and rework my series to add this macro system in the current 
code (there are new formats, take a look at the READ macros to help you)

(if you resubmit my series, can you change the name `pixel_write` to 
`pixel_write_line`, like `pixel_read_line`)

I would be happy to review your work!

[1]: 
https://lore.kernel.org/all/20241122-writeback_line_by_line-v3-0-085d5810f6e3@bootlin.com/

> This is an early inquiry, I haven't written the patch yet; I'm asking first as the VKMS documentation suggests.
> 
> Thanks,
> Valentin Porumb

