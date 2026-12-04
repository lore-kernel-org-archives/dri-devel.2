Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A51B606A32D
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 11:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ffwll.ch header.i=@ffwll.ch header.a=rsa-sha256 header.s=google header.b=cMT3K5Y5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9B31112ED9;
	Fri,  4 Dec 2026 11:06:55 +0000 (UTC)
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com
 [209.85.221.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A5F4112ED9
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 11:06:48 +0000 (UTC)
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-48e20ed3b9dso767318f8f.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 03:06:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ffwll.ch; s=google; t=1796382407; x=1796987207; darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:mail-followup-to:message-id:subject:cc:to:from:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
 b=cMT3K5Y5G91fskX+3mJTB3IsrGJT2BqTaNW4IYfJnhSSNqip04X7QwX3TdOmfXGKsk
 IjIjchiShKTJdvJRtyfdN7bUXolCCgViO3Qda9B3lta/BETWfRD4+oAtNtLKKUy5mRD3
 BVvx0Q8bHsqeq/GOEBIRbEWi/xY3ojDk487K8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796382407; x=1796987207;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=LptF2zRIMXCWARwqLJ+dMsvgyegQ8Kk6hjrtcK1dfU4=;
 b=YY4Et2ZwrwE2IptNZ6TgrGLKbO8KS68jxBIxnFrEQ/10XyCgaG6XDi+Ri+vdRPtH/P
 6RM9HlmvgdEI8rsTXIurA3+pWCUCqgD9lpcin8qF0iUqKdWpzLosk2RUPgq/GeFQ8Sh5
 oFvk+oxbMIZlI5mNuBlUe0QhJ93Zk4eprUJfbZ1O897SPgU6/0g7lUgwaOJJ+cywhs4k
 AAVih1ofwS3Kh5remc2x+LjTvKQqXkQYeSqBrQbsuEOgqZvZiLRz6mEd6meLbkV0rgkF
 ct3DUP9UhuvsU7+waaCP22tkOMvaWkWks/JJ6b1wlP45Eq1qHpFbcJLx0SgV+AtyWEdZ
 Uojw==
X-Forwarded-Encrypted: i=1;
 AL+hErF+f7FMI4WdWnDGWhPx6WUjUF/BOz6l6EAS/7GonnJu+K3FZ5AVXfvbjtRML/Rd1PRc9aS0Iexb9es=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+URxu+ZpAXt9n7B4NOvnUMd160XNZKtGpXgDZ2ISRrHuVcEAda
 6+u6Jh9RW7IyIKnpyXxW90svGTiRI4nnqwdND2nIgZXMTy3yF1+7QaRMrcFFCyHI+6Q=
X-Gm-Gg: AZFdTZcKFCrwUBzJ7iEbIQy+XGyQ3pR6d+eCkhN9n4Ydy+9paGuzZuU3dGxdJfDWkiR
 47dUkYHZKPuoLjGC4aCrrQ9TPCbBdPOc1ssBIbthg3jW6tNWuYY4mbrD1ijPhhN0rlpNWB25wQi
 rNtkq1JXnv69B9omRRmWEm+X4hDWOIpPhXy5vFSyVjC/ARM/5HhgRYEg2y3UthS78zyMLFK67+4
 eJnArNNNV7WPx4X6iZJugo/bqQ7WaliMwFCDZ2C/8W4ZLOmJZOdSkznQBvLIdNQCH7CX0hPlkSw
 YONtFd3txPL8Tak6TwtM5LnQY4CxEzXVjBi93VNBz7lYMn+fmqFLaYpDvqf7hp0+Q7nJssd4yEN
 rvQF2rpbBymdYyl/R7JA3adgVHxSgtPbI8O6aTM2c1ju8jPpj+LLyirpIXdbzO4JEL0VAg2fRiX
 i/ufwjkWtO2+r88yRy+bZNo9IhGTrwkB23gPYhRE/44A8zVQu4xfripbEoJZABshnxrB6lPrVDT
 ODI2MdnoMnpAjFOAwut7yxMPQYSyOiWpyx32vut6oCa7n0pgzNKthICTVpifiGwmFYTk8dGZ7qO
 821M08O51Glh/VczhvbP2MYjPBuOjjF902L2Yjc=
X-Received: by 2002:a05:600c:470a:b0:4bb:aa4f:c027 with SMTP id
 5b1f17b1804b1-4bbeb603179mr33919285e9.0.1796382407177; 
 Fri, 04 Dec 2026 03:06:47 -0800 (PST)
Received: from phenom.ffwll.local ([2a02:168:57f4:0:5485:d4b2:c087:b497])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea29f9fesm43087835e9.10.2026.12.04.03.06.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 03:06:46 -0800 (PST)
Date: Fri, 4 Dec 2026 12:06:44 +0100
From: Simona Vetter <simona.vetter@ffwll.ch>
To: Jani Nikula <jani.nikula@intel.com>
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dave Airlie <airlied@redhat.com>, Simona Vetter <simona.vetter@ffwll.ch>
Subject: Re: [PATCH 2/2] CREDITS: Add Jani Nikula
Message-ID: <axKexJFvaK6OG7Zl@phenom.ffwll.local>
Mail-Followup-To: Jani Nikula <jani.nikula@intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Dave Airlie <airlied@redhat.com>
References: <20261203204011.28738-1-jani.nikula@intel.com>
 <20261203204011.28738-2-jani.nikula@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203204011.28738-2-jani.nikula@intel.com>
X-Operating-System: Linux phenom 7.3.3+deb14-amd64 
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 10:40:11PM +0200, Jani Nikula wrote:
> As I move on from drm/i915 and Intel display maintainership, it's a good
> time to add myself to CREDITS.
> 
> Cc: Dave Airlie <airlied@redhat.com>
> Cc: Simona Vetter <simona.vetter@ffwll.ch>
> Signed-off-by: Jani Nikula <jani.nikula@intel.com>

Acked-by: Simona Vetter <simona.vetter@ffwll.ch>

Thanks a lot for all the work and care you poured into this, really
appreciated working together with you over the past more than a decade!

And all the best for your next endeavour, wherever that may lead you!

Cheers, Sima

> ---
>  CREDITS | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/CREDITS b/CREDITS
> index 226a71e45edc..dd5a1028cda8 100644
> --- a/CREDITS
> +++ b/CREDITS
> @@ -3087,6 +3087,13 @@ S: 2364 Old Trail Drive
>  S: Reston, Virginia 20191
>  S: USA
>  
> +N: Jani Nikula
> +E: jani@nikula.dev
> +D: The drm/i915 driver, DRM subsystem, Sphinx-based documentation system
> +D: drm/i915 and Intel display maintainer 2014-2026
> +D: drm-misc maintainer 2016-2017
> +S: Finland
> +
>  N: Sekhar Nori
>  E: nori.sekhar@gmail.com
>  D: Maintainer of Texas Instruments DaVinci machine support, contributor
> -- 
> 2.47.3
> 

-- 
Simona Vetter
Software Engineer
http://blog.ffwll.ch
