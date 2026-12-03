Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C167606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 12:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=T2zFMyAd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEF1010E720;
	Thu,  3 Dec 2026 12:36:19 +0000 (UTC)
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com
 [210.118.77.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F35A112885
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:36:13 +0000 (UTC)
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
 by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id
 20261203123612euoutp0183847dea48213bceabe43d431fae6c3e~tvpSpNp592130821308euoutp01Y
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 12:36:12 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com
 20261203123612euoutp0183847dea48213bceabe43d431fae6c3e~tvpSpNp592130821308euoutp01Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
 s=mail20170921; t=1796301372;
 bh=ms5OKR/9AIhlpNhxMilu7C3ooLqN9vd88Ho5bTAJrwE=;
 h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
 b=T2zFMyAdLa+xyaAiBEtU1pG7uPYyHuUqeNhlg2K2osTAC/l7bAfhKybSlEVLYMmsu
 kRKymSVhnprxV+FMzOVdmS7R3oSgRMSV8UiRdm92tTNRIK4YX3HE2DMA/fRdflKShe
 EPDSLTpWlppu1W8GJtJyajqddT3vognrEva/PpQ8=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
 eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
 20261203123611eucas1p26d86a7891600360029fe938c8225c567~tvpSBXArR0426304263eucas1p20;
 Thu,  3 Dec 2026 12:36:11 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
 eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
 20261203123610eusmtip16936946e40816e636470da1c2de81832~tvpQ3lq9D3160731607eusmtip1-;
 Thu,  3 Dec 2026 12:36:10 +0000 (GMT)
Message-ID: <8e78d465-78ed-4ae5-a34f-a3a31dfc9d0e@samsung.com>
Date: Thu, 3 Dec 2026 13:36:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH] drm/bridge: lt9611: Don't override ADDR strap when
 strapped low
To: dri-devel@lists.freedesktop.org
Cc: Laurent.pinchart@ideasonboard.com, andersson@kernel.org,
 andrzej.hajda@intel.com, jernej.skrabec@gmail.com, jonas@kwiboo.se,
 linux-arm-msm@vger.kernel.org, luca.ceresoli@bootlin.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 neil.armstrong@linaro.org, rfoss@kernel.org, sam@ravnborg.org,
 srini@kernel.org, tzimmermann@suse.de, Hongyang Zhao
 <hongyang.zhao@thundersoft.com>
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261030092527.131154-1-hongyang.zhao@thundersoft.com>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261203123611eucas1p26d86a7891600360029fe938c8225c567
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261030092555eucas1p2a8b5fb48248e47b935daa0c0635912d1
X-EPHeader: CA
X-CMS-RootMailID: 20261030092555eucas1p2a8b5fb48248e47b935daa0c0635912d1
References: <20261030074518.516993-1-m.szyprowski@samsung.com>
 <CGME20261030092555eucas1p2a8b5fb48248e47b935daa0c0635912d1@eucas1p2.samsung.com>
 <20261030092527.131154-1-hongyang.zhao@thundersoft.com>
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30.10.2026 10:25, Hongyang Zhao wrote:
> On Fri, 30 Oct 2026 08:45:17 +0100, Marek Szyprowski <m.szyprowski@samsung.com> wrote:
>> lt9611_sleep_setup() writes 0x8023 = 0x01, which overrides the ADDR
>> strap and moves the chip to I2C address 0x3b, and then configures the
>> ADDR pin as an output (0x8157/0x8149). On boards where the pin is
>> strapped low (address 0x39, e.g. Thundercomm RUBIK Pi 3) the chip
>> becomes unreachable as soon as the bridge is disabled: all further
>> register accesses NACK and on resume the bridge fails with "power on
>> failed", leaving HDMI dead until reboot.
>>
>> Skip the address override and ADDR pin setup when the device sits at
>> the low-strap address.
>>
>> While touching this driver, also fix the misleading error messages in
>> atomic disable path.
> Thanks for the fix. Tested on RUBIK Pi 3, and the patch works as
> expected.
>
> Reviewed-by: Hongyang Zhao <hongyang.zhao@thundersoft.com>
> Tested-by: Hongyang Zhao <hongyang.zhao@thundersoft.com>

Gentle ping to DRM bridge maintainers...

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

