Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03E7606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=njPsaN2B
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E3491126F4;
	Wed, 16 Dec 2026 10:21:46 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F36641126F4
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 10:21:40 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so17871315e9.1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ursulin.net; s=google; t=1797416499; x=1798021299; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sOf73bTGWUSQ3HvGCqCqj+SS0a7dOs4NCX5d0G2ggIg=;
 b=njPsaN2B0Tu1Hys50lTIQmSkYm/H3Kb6upJxghLrbnxX8BUqEmcZdvXUgQBjuxRxhc
 7/osJpEdtfTHcEs6kkITi05sd0jdhHhzVu+6urZclXXNIgbMyaOHu0OAJBnSXTh/vnZA
 E/8r7UxTFY0CZTG9UXBJUI3FpqwFRZtZvCPADp2Fi4UDnPsabeHfWqAhcHbGpNb9BIrL
 DWzPII/k11MZDOVZFa7NqffZALROcZIolW3JTC2DnhbkEGfy9rym6pfvP8nGj5icSeId
 87W96Tn+swKULQaiefGetKnQz8KDcYAyAO4/dfHYAwXpMetXFqcp5p2iGTeRt3AVti/U
 lSvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416499; x=1798021299;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sOf73bTGWUSQ3HvGCqCqj+SS0a7dOs4NCX5d0G2ggIg=;
 b=i+MTjnatKxVYGha/E8jkY6vjy/WdkFmY+xg7U7TNmURzlqRPWfStgyE9U4I/2nEg4q
 5Qraxb8SEhLATLRrItXpnBkiL+jrWFc7094csuNB0RTQLl7rzc53LTc8UMGk/khM06tZ
 FsYTBKlboL5JFaaR4Bww+xoloLM9b/RTYBo2SnW7iH68aQ+CQ9lBbxPuPkrbtw4uJqAq
 DaBM+5leKVI8On7dUzRk+uxaOnGZlvNdJilbroU6bVmxfQ0X4GMF6ypVLXVOOojnRyCM
 s7wyH8Va+DE6f+FLM3PEXR6vmx+h06LTI4T8SlL4e+HfLKSyql/duqvlJOS13HjWKp1i
 cElQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFhRLs5cRdZhwosvRoB5g0HbwOAjGvGgFNLzqnO/mZqUquPBvKo4OUI/0HT3Q/bSHG9hQ+EUyH+V+I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDb8+Ytxs2gRXUiEu5p4tW1XYZlaVDRTenn2dmKZ3uDn5zFKt0
 Z1GHUkv1WVKQDZNVVw3eIWpK/S2Ibs33gGeu41tOR/NCZFaBZVbnWwh65dE2NXrzUG0=
X-Gm-Gg: AZFdTZfEggHZQ/qyWVZ/xie611ESZprfa7LXhdE2jmXqHuoBv0B9eqLw1dM1oj6TxXv
 K2moECWTyI2urZyqbft3yoEYgEhI2oHPjf/bxFm+xDiVcXXm84IQnIEdvhHYoRQ1unnEyLdG41M
 gRXYnyrvATzOq8CCj15G4/nzxgHqCwZbqsivypHktulDD0in8hlryLG4IO97UkpGobtHl6DlPuk
 QfHGaSWI8my7tcBLXNLBuVtJvVPrgQew6OvdrAMX7DSCkefw24ASt+gA64Zf3ZOxw4+Ikhi6n4I
 kQLPBmdqN6gTeynbzKvCWXnfPPfXdZCP0zKVf74SGv0Ek4kxIf5tkNZTv0kEk+YW8PNqfHijYuY
 V0j3BQH0KyndQIwFR7xvjF/ekG+Fk2AVKoGQL8C3sDMSNiiKLZUbVDtGn8ydWtYN7C9wMjNfejc
 04MUBcBX5FkIvErOKKzH3kDXHv5256gcN9X3D/mDUu/ayNZfeIMqG2LEB1s1PyqTtu6Q3I9jHPi
 XGLCgZSLai/uj1M3YeObDHkuwF2z0N8MQko7qBZmm+o1lOgFCEQA17fCeeR6mwmbAf7+prV2zO9
 dYC3z8i1+udMhdVVWeEmcRpu8uzKI4JQn4XDECeEAfGt7AaBNinORMjMynzDX8sd1G0=
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id
 5b1f17b1804b1-4bd936c9588mr33506105e9.29.1797416498841; 
 Wed, 16 Dec 2026 02:21:38 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c41cf49sm4196227f8f.43.2026.12.16.02.21.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 02:21:38 -0800 (PST)
Message-ID: <7cab5f8a-beac-4c3d-b844-a73dfeb112e5@ursulin.net>
Date: Wed, 16 Dec 2026 10:21:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm: Release the previous file owner from an RCU callback
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Emil Velikov <emil.l.velikov@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, dri-devel@lists.freedesktop.org
References: <20261215-feat-drm-file-pid-rcu-v1-1-16ab249a68ef@linux.dev>
 <ca707851-b8d0-45cd-907e-848f88ab5431@ursulin.net>
 <20261216020530.2724046-1-qiliang.yuan@linux.dev>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261216020530.2724046-1-qiliang.yuan@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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


On 16/12/2026 02:05, Qiliang Yuan wrote:
> On Tue, 15 Dec 2026 11:25:15 +0000, Tvrtko Ursulin wrote:
>> I *think* I thought about the ping-ping case when writing this, but
>> AFAIR did not think it was a realistic. Since now this proves otherwise,
>> but sashiko is quite unhappy with the first draft of the solution, I
>> wonder how (un)acceptable it would be to simply allow virtio-gpu to opt
>> out from owner updates?
> 
> Nothing in the stall is specific to virtio-gpu, it was just the device
> in my test VM. Any render node fd used by processes in turn waits in
> synchronize_rcu() on every owner change, whatever the driver. An opt-out
> would have to be set driver by driver, and those drivers would then
> show the opener rather than the current user in fdinfo and in the
> debugfs clients list, which is what drm_file_update_pid() was added
> to fix.

I did not realize the numbers from v1 were from a synthetic test case. 
What is the impact on realistic use cases? Do stacks really ping-ping 
ioctl to ioctl so much?

> v2 keeps updating the owner and addresses what Sashiko raised:
> 
> - If the callback cannot be allocated, it falls back to
>    synchronize_rcu() and put_pid() as before, since the owner also gates
>    SET/DROP_MASTER without CAP_SYS_ADMIN.
> - The allocation is charged to the memcg.
> - The owner is re-checked under filelist_mutex, so a racing update does
>    not queue a callback for nothing.
> 
> v2: https://lore.kernel.org/r/20261215-feat-drm-file-pid-rcu-v2-1-9e23e6229f56@linux.dev

I'll have a look later.

Tvrtko

