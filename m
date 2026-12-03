Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A31606A32C
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:50:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Yxg+z8fJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 707DE10E752;
	Thu,  3 Dec 2026 14:50:52 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B71510E752
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 14:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796309445;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
 b=Yxg+z8fJqsLWstxEEosEUy8YyrmUVn5iO3QDNspTF+7okXIC0C3VMxgvxNgb6vQG2wWQYo
 5veL5bzTyYm8zZVqh4Om2VtXl8or6Bnrxzf3JX+/CaYpzjZFUyS9Kyw4qJaurhfZlhHf0G
 Rze7S/oJBYi6YYuBAh/E2kEN6EmJa0U=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-363-SvkzSeMcPM2Tbr3Ik8nhwg-1; Thu, 3 Dec 2026 14:50:43 +0000
X-MC-Unique: SvkzSeMcPM2Tbr3Ik8nhwg-1
X-Mimecast-MFC-AGG-ID: SvkzSeMcPM2Tbr3Ik8nhwg_1796309442
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bb6bbc025aso112029505e9.3
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 06:50:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796309442; x=1796914242;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7O8I1NW+60i8elDi0fmGMmYreqwhucbIWe8U/Pr7RgM=;
 b=COdBYabZ26oFjmNrAdRSAtAVIs0m5yYFqbNaahpt7C8a8hV+8dhPw1f4++bP0Ff+2Y
 j51V+JZfIDElHO1apVvoykjcM0DtmLq9SYPfB+vMNKcBlZoe0oGgTQmIVmMs/gnqdBsY
 HfR7wJvRMQLKxYP4bwEKs7GD9a+l6bKIqecdv70J2OOW9Z6/oB62GIOfQnN2oHKSp/6k
 6baFiPBG9tr2t32ZIPEGv6yttHqNp1+5CZ/CW7bHl14t0zp6jYWYv7P/5DXkGFAS2xk3
 y2jKtyOt45orXQHfpEyTUrrMiUmJBQFiQaMtfryqmyGGkubLSeFPCv3nCvIFe0J26hfC
 rMWg==
X-Forwarded-Encrypted: i=1;
 AL+hErF1Bt2EiZQNBtMUwkS5G/ktLJ4SHfkv+5fpR9GEhmDwGu7iFMp2Zl9RtBMCUEgTPA/RO6tNiatltYY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9m5S+GSPTyFjiE+3lvgjjRDrmgX0YN/ieJthC3+IjNzggutkVj
 2QSeacxQWh/eYvmkIbKh6FkY4EYPRhD66+DPbowHtHG9Yse5Bjd1VoXDUmo8741FqbvZJRZaUNG
 jXhGbvCHTUPYAjmgtiPZEjymoGgnQ3yss8fPvu5+GlKM6Z7eylG2ZEvm6IQVd202RgUEZ0w==
X-Gm-Gg: AZFdTZcxbmEoaHGODKOUx2yje/8tzQQcX+qoUpvkuL9nh0knZsUc0DlXbz4vmvcwJmP
 FoECl0tOu4GY8p3gjJTr3F/wdegT2t5hzyuvCD5LN2yV3En7ckTDGnZB7cz/FOJwfBB5NWGOR9C
 9f5iLBh8fOm9lu+TZRuJZYwkIpFtrcG6InCbuOMyrj9yk09SxImiOaiFLs+ru0GbLHRn+w+2raZ
 V23WxTj5TxZK9mu4vtJqUisCTYLbGVz/uu9aFeEmWkNOAGJp1TVGmCnF6XQpWWaT/yi/xPZVbCx
 EKy0DLJrVPqABhuhHXiylgAjQhSr0/Cy3ak8RHrfoMtHDOOK03Gbgpj7LUU1Lo2eKL9yvOpg3vJ
 5IQv6MvU0HSYjAF73a33JUh+sTXQF+6aqGwdhCbVzMxBmEDBdQwqrT+2LN/zp3FgFbQ5YF4l6IY
 YU2pu0okXs1JGQCV37/+4=
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id
 5b1f17b1804b1-4bbe561de52mr32078685e9.23.1796309441855; 
 Thu, 03 Dec 2026 06:50:41 -0800 (PST)
X-Received: by 2002:a05:600c:4e87:b0:4bb:e561:dda2 with SMTP id
 5b1f17b1804b1-4bbe561de52mr32077965e9.23.1796309441159; 
 Thu, 03 Dec 2026 06:50:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9?
 ([2a01:e0a:11aa:87f0:ea69:b2b0:2dae:5ef9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb906640a2sm743836585e9.0.2026.12.03.06.50.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 06:50:40 -0800 (PST)
Message-ID: <7b0e7343-67a6-49c6-9300-b1cc33851b83@redhat.com>
Date: Thu, 3 Dec 2026 15:50:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/3] drm/panic: Speed up QR code encoding
To: peder.bergan@gmail.com, Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261126-perf-drm-panic-qr-v1-0-51856937dc4d@gmail.com>
From: Jocelyn Falempe <jfalempe@redhat.com>
In-Reply-To: <20261126-perf-drm-panic-qr-v1-0-51856937dc4d@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nhIPkdqqMTSbWrupXZZunrHHHNq8VhNSJBxWNwYrtrg_1796309442
X-Mimecast-Originator: redhat.com
Content-Language: en-US, fr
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 17:53, Peder Bergan via B4 Relay wrote:
> The DRM panic helper encodes kernel log data into a QR code. Speed up
> encoding by searching alignment centers per axis, applying fixed mask 0
> during data placement, and simplifying exponent reduction in
> Reed-Solomon error correction.
> 
> I benchmarked the extracted encoder with Rust 1.100.0 on an x86-64
> Ryzen 7 9800X3D. Across 12 paired warm runs per workload, median
> version-40 encoding time fell from 1.778 ms to 0.277 ms with a
> 2,900-byte raw payload and from 1.782 ms to 0.284 ms with a URL and
> a 2,800-byte payload encoded in numeric mode. Both workloads produced
> identical QR images. The timings cover encoding only. Log collection,
> compression and framebuffer drawing were outside the benchmark.
> 
> In the differential checks, each patch preserved the returned width
> and all output bytes across 6,002 raw and URL test inputs. The mask
> traversal check covered all 40 QR versions, including the remainder
> modules.
> 
> I also ran the drm_panic_helper KUnit suite in x86-64 QEMU/KVM with
> the QR URL empty and with a URL configured. Both runs passed all 45
> checks, including 15 QR cases.

I pushed it to drm-misc-next.
Thanks for your contribution.

Best regards,

-- 

Jocelyn>
> ---
> OpenAI Codex assisted with coding and testing.
> 
> ---
> Peder Bergan (3):
>        drm/panic: Check QR alignment centers one axis at a time
>        drm/panic: Apply the QR mask while drawing data modules
>        drm/panic: Simplify QR error correction exponent reduction
> 
>   drivers/gpu/drm/drm_panic_helper_qr.rs | 59 +++++++++++++---------------------
>   1 file changed, 23 insertions(+), 36 deletions(-)
> ---
> base-commit: 5ce32a0c94a827ff44ee60898c28060714dcff75
> change-id: 20261126-perf-drm-panic-qr-58b69ed0f455
> 
> Best regards,
> --
> Peder Bergan <peder.bergan@gmail.com>

