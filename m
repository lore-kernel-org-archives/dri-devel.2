Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FB2606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=jILhcTMe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85A5B10F8C5;
	Mon, 14 Dec 2026 17:24:57 +0000 (UTC)
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com
 [209.85.218.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D19EF10E57D
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 12:05:12 +0000 (UTC)
Received: by mail-ej1-f52.google.com with SMTP id
 a640c23a62f3a-c521de65d01so394190166b.1
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 04:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=pardini.net; s=google; t=1797163511; x=1797768311; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
 b=jILhcTMeRsiQs4y0XRdkbQh2/tMDN4eRmmq6+RreFYJT/Oj9GbO19jVmjGLN1Y1sZV
 Q+mrrG5qjtfwNw6Lr2CgU+ZSO0n7hC6J9HFeqHRN2EKOvY+A+cLIELtz0tyiD8y433dM
 tRomzcfwLvULqDVSl3NSH09TCN+5I8qJcU5KK4XYFz4eJ6M0PUIUAaBvHS1AvtZF+z8A
 cfPCnJ/y+bqr5jyIH4N+UxRzUs17w+toMmxwRjSw7E3RYys2InYTKD2R46bvODTMBjTG
 xeWWCZMTfMc8nQVvY4mIow451bNRj/HKpoYhdBY48VtBLEoOM4jdmgfXITcYgiogslqN
 XeMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797163511; x=1797768311;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5+JBphGql5UARZ0tHF4itDLcIy4SK7cUZWv8pP9+yQ8=;
 b=Jv1nhFlJbMORwSo1dzNradl0lQavabJNjUnaMtDcNoY62rFP6cylJ1hIm7SKw+kNeD
 HnduXGZSGkiiQTyHggoyHQYiShUdzFYure/+gK2rkq3c8essQTNc0lFFsllucGIvZIKE
 MYicA5pahkeOeogjudrwoAsy43uQtf3U83MiXLaDq2iafDfkrBnmMTS4JDzvbUgXWlL0
 nDUcO2WOE2YZ1XigIsq7nQpb/jUutJOA89RyOWQw3ZYpdOetb/wQsCUObDgJQ16oalQg
 q+fjw0K/q+OMEa0JxHqeax9FOkub5r7+7FIHs8Km5d9shleA7Jmhti98aPdi/moite6L
 gl/A==
X-Forwarded-Encrypted: i=1;
 AL+hErHYG+rsKmFrdspV+o91t15ZAC4lmThLHMCRHCzov+L+SV4i4MUCf1GNNPCJshdaDWK7iTkVrBAELno=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF4NpJkdsMHRsv1vxGGCR+vwtonRZ+lwn0/PZeWn/MKZ8eJaEXT
 of1cbpxSb4HS5qeSqLs3ECJbJQXExhIjf+aYF0ao1+sPYrAr0k0Lj/mJCpHMzXlvNA==
X-Gm-Gg: AZFdTZfOaQXayyk7NrzSA60f92XBzHATTYUEIWc3wgVcbABJZO9gHArcbeGcUCguFAf
 F54mDvASxeDCM2vDLxzdGsLYjxMiIZ3PvqNM3kbJoKcudD4R+A7JDEZpVIqA7qLWkufCNMBI+Yr
 sQMaL/y4jEwtt53Mi/E03nAJmMeUxI28fIuwSIGIwu8GDxVD1b+dASL5HTIUdrY1uH0vahe63kg
 /ylC4JMJqpgyzsLC4eyiFdfgfKj4s0yQlFwyAvK+iW6MSYCXnEkoV96nlZm8H7uaYySHuPv1LNB
 V/UftU56Hrh2LzyPEtAfGEZoZPv3XV4Pp2VLjAwfm8dXGlPx2uxHde8dVJ8UEiq82b5jL2nhEzQ
 ZEXB1KRtzCu9/kxnnV1KdXlpdAOuh7UPMOyT+c/+OKi/kxnDpMwMx6IryZ7HXnPWTIkkpTt5GkL
 ZGc7J8G5zBeusYHPk4SDMQPLFRZMs5q25IdFCZV51jeINDSdAMhrgpRQyUnRbluWapRrpPXjiPT
 0mZ4ms+scCEblTqWuVo/9HWDtlBlH5QlQN8EvZyzkic1IMVpX+hbxSo6hWfdJhlfAa9v1pi+Zjd
 WT04wM2epFX80Pi2BtO/2mAcw5p9updFVfx12rVF5CMS188AAecwKIDeOFf607yR+x+QamXwRH+
 GbPktv5bkEWifvsYNT+ZFqBmS6bPlsa2SGO6gILUwqsRYcnJYyt5CHel2RBHQpidMKef/tbyO35
 08fQ==
X-Received: by 2002:a17:907:d0a:b0:c42:2f4e:522a with SMTP id
 a640c23a62f3a-c55edd8a1b8mr228248466b.25.1797163511169; 
 Sun, 13 Dec 2026 04:05:11 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:30a4:f750:3818:f3c5?
 (2a02-a466-4d7a-0-30a4-f750-3818-f3c5.fixed6.kpn.net.
 [2a02:a466:4d7a:0:30a4:f750:3818:f3c5])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c560168150asm58700866b.11.2026.12.13.04.05.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 04:05:10 -0800 (PST)
Message-ID: <9905e3f5-0600-4b08-90c3-cb01ea43bb9c@pardini.net>
Date: Sun, 13 Dec 2026 13:05:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/pm: use the VBIOS trained UCLK levels on the
 MacBookPro16,1
To: Andre Eikmeyer <dev@deq.rocks>, amd-gfx@lists.freedesktop.org,
 Alex Deucher <alexander.deucher@amd.com>, Kenneth Feng <kenneth.feng@amd.com>
Cc: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261024162109.307247-1-dev@deq.rocks>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20261024162109.307247-1-dev@deq.rocks>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24/10/2026 18:21, Andre Eikmeyer wrote:
> The Radeon Pro 5300M and 5500M of the MacBookPro16,1 (Navi 14 boards
> 1002:7340/106b:0210 and 1002:7340/106b:020f) stop answering SMU messages
> as soon as UCLK switches into its third level.

Tested on a MacBookPro16,1 with the Radeon Pro 5500M (1002:7340 rev
0x40, 106b:020f, VBIOS 113-D32206U1-020). That's the other board ID;
the tests so far were on the 5300M. Fedora 45, kernel 7.3.8-300.fc45,
with this patch applied to amdgpu.

The patch corrects the levels at boot and again after S3 resume:

  amdgpu 0000:03:00.0: UCLK level 2: 736 MHz -> 598 MHz, as trained by the VBIOS
  amdgpu 0000:03:00.0: UCLK level 3: 750 MHz -> 736 MHz, as trained by the VBIOS

With it, the desktop is stable. After years of trying, this is the
first time Linux has run properly on this machine. Thanks!

Tested-by: Ricardo Pardini <ricardo@pardini.net> # MacBookPro16,1, Pro 5500M (106b:020f)

Thanks again,
Ricardo
