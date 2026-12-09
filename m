Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0B3606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tFktdgs4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B9D310EBF9;
	Wed,  9 Dec 2026 14:09:36 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA8F810EBF9
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:09:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7CEA44E4192C;
 Wed,  9 Dec 2026 14:09:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 49774601DE;
 Wed,  9 Dec 2026 14:09:29 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 383E311ED18BE; Wed, 09 Dec 2026 15:09:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796825364; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=oJ8k6Ofy6t0hIJrM6m897fJ1BSF72myJTLoBHTiMCkg=;
 b=tFktdgs47I+KV2G+jEQzO+pvLagP3DQNWKYSKrlX23/8EbZ7KX23qleRgm20Gb+fIHKL3g
 2sRRnrN1QmvolrqotBujQdOIAeiLUcM4EQyZjmrYDdyan557ACDfpQXNaFy1zhm+kvvaNk
 Zn5snikEScdD+qRwT55ghZKUmqGpxx0whofmSG4H+UttcLrgTW010WY+l776bhSrpSkbfw
 Q8781nct64bToZr7a5Mq1yaE4r9MqSMAtfIKkAuydF4QvK/37VQ2yl1k8TYL0w1xmj8+hb
 AIkdh7Fh3DhZaIOAqLBU/V4ApDyiZK4zKz5mlfRoEuGvUq2QvpDECd2oKE7L6w==
Message-ID: <3aa0cf42-6055-4156-ba52-587ce18b326f@bootlin.com>
Date: Wed, 9 Dec 2026 15:09:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/vkms: init vblank after modeset
From: Louis Chauvet <louis.chauvet@bootlin.com>
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter
 <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Harry Wentland <harry.wentland@amd.com>,
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito89@gmail.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261209090712.478143-1-oaroraetimis@gmail.com>
 <179682289807.2752957.14542667601623158033.b4-ty@b4>
 <axlY3HIZC25cC6ii@Oarora> <46a087ee-aace-49fe-baa6-f53c6a3d7122@bootlin.com>
Content-Language: en-US
In-Reply-To: <46a087ee-aace-49fe-baa6-f53c6a3d7122@bootlin.com>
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



Le 09/12/2026 à 14:49, Louis Chauvet a écrit :
> 
> 
> Le 09/12/2026 à 14:37, Oarora Etimis a écrit :
>> On Wed, Dec 09, 2026 at 02:28:18PM +0100, Louis Chauvet wrote:
>>>
>>> On Wed, 09 Dec 2026 10:07:11 +0100, Oarora Etimis wrote:
>>>> drm_vblank_init() registers its drmm release before vkms_modeset_init()
>>>> allocates the CRTCs, so the CRTCs are freed before the vblank timer is
>>>> canceled. An in-flight commit can re-enable a CRTC after
>>>> drm_atomic_helper_shutdown() and re-arm the timer; the timer callback
>>>> then runs on freed memory at the final drm_dev_put().
>>>>
>>>> Call drm_vblank_init() after vkms_modeset_init().
>>>>
>>>> [...]
>>>
>>> Applied, thanks!
>>>
>>> [1/1] drm/vkms: init vblank after modeset
>>>        commit: 45fbe4a3df446c5beebba91b5c4cd2c377e8c7ed
>>>
>>> Best regards,
>>> -- 
>>> Louis Chauvet <louis.chauvet@bootlin.com>
>>>
>> Dear Louis
>>
>> Sorry,please hold off on applying this one i found problem, and I'm 
>> working on a v2 ring now
>>
>> I will send it soon
> 
> Too late :)
> 
> The issue don't break compilation, and kms_plane was green, so that ok.
> 
> To avoid this next time, if you find a bug on patch that is already on 
> the mailing list, please inform as soon as possible.

Ho, sorry, it was reported by Sashiko, but it was not in my inbox... I 
need to remember to check the mailing list and not only my inbox...

Is it possible to configure something in sashiko to get a copy of the 
sashiko reviews when I am the maintainer?

> Just send a new series with the proper Fixes tag.
> 
> Thanks,
> Louis Chauvet

>> Thank you,
>> Oarora
> 

