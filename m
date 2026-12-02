Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59055606A325
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 03:15:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=GlOG6mYk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA98310E1A6;
	Wed,  2 Dec 2026 03:14:56 +0000 (UTC)
Received: from mail-m16023653165.xmail.ntesmail.com
 (mail-m16023653165.xmail.ntesmail.com [160.236.53.165])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 36F7A10E257
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 03:14:49 +0000 (UTC)
Received: from [172.16.12.74] (unknown [61.154.14.86])
 by smtp.qiye.163.com (Hmail) with ESMTP id 56c2ce0a6;
 Wed, 2 Dec 2026 11:14:46 +0800 (GMT+08:00)
Message-ID: <65a8a4e2-060e-47df-91a0-215ca9b82815@rock-chips.com>
Date: Wed, 2 Dec 2026 11:14:46 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 01/20] drm/bridge: Select VIDEOMODE_HELPERS for
 DRM_OF_DISPLAY_MODE_BRIDGE
From: Damon Ding <damon.ding@rock-chips.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org
References: <20261130115152.1797928-1-damon.ding@rock-chips.com>
 <20261130115152.1797928-2-damon.ding@rock-chips.com>
 <sashiko-outbox-241003@kernel.org>
 <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Content-Language: en-US
In-Reply-To: <eb64c425-0708-4d12-89f0-b59a1978deca@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa234bf5d3d03a8kunm47f4f117b55281
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
 tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDHkpNVh1MT09OGh1IGkNCGVYVFA
 kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSU
 9PT0hVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
 b=GlOG6mYkhpc2z7MmIcG19YWG/jORaZA+dJpf9wArgITlAXqHi9yjxxhgaSlYsf23UZcjSLRSWjFlyEuXh3gDmvmUe1PjfdW3eTYoy/CvmwzsS3U3EYI0hJmwTOFhw1JSLoDZyrdDpvnyJH1Oixc9UpZg126udg4M3KvyyTRgzRY=;
 s=default; c=relaxed/relaxed; d=rock-chips.com; v=1; 
 bh=zhPksHL8dUZ1MQaluq+vrWtQ/viEZdJBbyt/AU6Xsj8=;
 h=date:mime-version:subject:message-id:from;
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 11:01 AM, Damon Ding wrote:
> On 11/30/2026 7:59 PM, sashiko-bot@kernel.org wrote:
>> Thank you for your contribution! Sashiko AI review found 1 potential
>> issue to consider:
>> - [Low] drm/bridge: missing Fixes trailer for DRM_OF_DISPLAY_MODE_BRIDGE
>>    Kconfig fix
>> -- 
>>
>> commit 20f3aa93e75cba6636f19349ca39a796365e22bc
>> Author: Damon Ding <damon.ding@rock-chips.com>
>>
>>> drm/bridge: Select VIDEOMODE_HELPERS for DRM_OF_DISPLAY_MODE_BRIDGE
>>>
>>> The of-display-mode-bridge driver calls of_get_drm_display_mode(),
>>> which is provided when VIDEOMODE_HELPERS is selected.  So far the
>>> dependency has been satisfied by the users selecting
>>> VIDEOMODE_HELPERS themselves (e.g. the Exynos and i.MX DRM drivers),
>>> which breaks as soon as a user does not, resulting in undefined
>>> references to of_get_drm_display_mode() at link time.
>>>
>>> Select VIDEOMODE_HELPERS from DRM_OF_DISPLAY_MODE_BRIDGE, so that the
>>> dependency is always satisfied.
>>>
>>> Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
>>
>> [Severity: Low]
>> Since DRM_OF_DISPLAY_MODE_BRIDGE was introduced without selecting
>> VIDEOMODE_HELPERS in ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver
>> out of imx directory for multi-platform use"), should this commit include
>> a Fixes: tag:
>>
>>    Fixes: ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver out of 
>> imx directory for multi-platform use")
>>
> 
> Hmm, I don't think the Fixes tag is needed: ba2db93cf3d5 is part of this
> series.
> 

A typo: it should be 20f3aa93e75c instead of ba2db93cf3d5. ;-)

I mean this patch is a prerequisite of this series, so the issue only
exists within the series itself.

> Best regards,
> Damon
> 
> 
> 

