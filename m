Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED41D606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GzjtSNlg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2230811387E;
	Fri, 18 Dec 2026 19:15:36 +0000 (UTC)
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com
 [209.85.222.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D53D31138C0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:15:24 +0000 (UTC)
Received: by mail-qk1-f175.google.com with SMTP id
 af79cd13be357-94b0361b7cfso222490285a.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621324; cv=none;
 d=google.com; s=arc-20260327;
 b=j4R5jiJ3BkrceyKGEoJD3kKfECHJfgGUjzxK5F212Y5K44arGqUYKTU54THzCM6Vfn
 DfDVCdbw8CCKPoUWi/0FykZVT89wF2ps12ukqjFwc3eOSCRBeWAdq4IDfPSzZu18YpR8
 rtPVoRySiEsd7qt+hP+OcGiFXYxR7IEp1irq7XIyPFDLYFCL2mCL0jHveN+AQ6yG7N3P
 m12zQDdfs+aT8mrJI2ZAg0lTFulzp/oj22FDSpEjz/ugcgkSdHpU/HY7pc/nS0MgvGn2
 RUZdQokcI4lTQ6uMBTBAvIQ6zyg/u78WAktw7zou7LHOoXfLWkOmnDnhOUKJZCXs/qkZ
 bsSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
 fh=NKQPG/uymE1Y7jOLTo2+dk1IQs+p8QO0VXhktW+V0NA=;
 b=LIKaVciL4FvzbUkJ17WEJRNOctX9rLtAhP7+MuFgtuO94nyXU0J/ldHaf84iRa1Rz/
 WxMM3YwgjlSxZ+nrljvBVsq6FU40CzFsqWlDHQrIySuiRQrgZ++CtGe5aep8ac+K6bhz
 H8tc45yKvJqpLUF4T4QxAnO3r+q+a8qnAHq6WLO66ENPywgoV4cWbg7GDmvskiLhtoqJ
 6ZxpxMVFyw5k1g5pf32n9LP4EI0322VPz6npwNfSGv4qpOLQYqUVeb/SeO3j4ygA6u1t
 qGilIY8sRVZLcsNYG6o1Jl2t6iK/+8tQgfGiiAMPH2Qbw5q/4izaQDx660Hgc8KvkoNH
 frhw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621324; x=1798226124;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
 b=GzjtSNlg/ya2vAucnXFqqLWlFLDWNh4pRtezmOcxHku/UKrlyqwY874JuEdahX59HZ
 TtjHgPYSpn2f/7OMp0RpXsDT1zsYsIXzPNs02OvqOhO4EHdcDAUk2DmV65psP38JY+MH
 xQLOuwMnHkLw5QtcfcSdok2YyyoEsFNnQH/WPwoCvjAr5d/8HaSZI94IeJS3pXnD+Qfz
 jad2Ee2KoWr/IFVFw+9v9Kyw4g2QWYfcYWP5swcF5giGSUrAlIU6NpXmpNz3Al854O9L
 4+W+iXnuWSQIYQQc159Epi3qMXZissrnAwM0MmDW55VjFOBshC+gQo13DijUQwc9/jNM
 MiUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621324; x=1798226124;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+avQpSqYQpdrepFZRH2JSHA4QfaIEYpi0Xqnuso3kuo=;
 b=zU/ft1QPiGnLkhf6YheTKLj+Bya+nGlZsWYUY7nCEu5wa7C5tJDbHtLvK5gf4PNEV+
 TRf38NJxI+pYruwnQ8LO0rg2qa2mxpUMHgKFJpK9STfABpCMzjvvTZKI2vqHCiEa/nAd
 XL35s08dhiAs5fjI8vIbDHxQHYVyyY8WV4+t0lRSnLfK7o0/7TVVjNkuLwuwcVWzKYQP
 XB+Kft76QpqN36d5slzeh6aNVF5nKc9q1hoO3SOawvXd111k1i+cLc2JrUA9Yf1mFwSS
 T7WDD/jDeKtvnaWlfvdLZa+qYJipm0AZB/B40Rq0SPnRVR4NEB1VPfrEQvcPsxOc8N2V
 nR0g==
X-Forwarded-Encrypted: i=1;
 AL+hErHlzkY1KJtlurOrAZ5EZrOBAXRKrL6hLMtjTi5bg8SEGCSdwV3iPt5SD06kc4hPJDJRAu05wD99Oks=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHvYihFx/Lo/v5dNCPRZjgVBcCGGMzZ/bCHPMdDQJbeKrB2liDW
 yyJsO5o7IbRW8qsLoh7CfSJXT2NWaP5tJb+3J1JSPpqIHgO4NCw1dMNYHVEvRHJihjOQ69Kjm8P
 rr6h1OdWeQErWULoIWsDaUgz0N4FRsxreNjA5LScj
X-Gm-Gg: AZFdTZcuftlrwd/jP+fATJIEzkHqAbzOh/xkzGdvKNtbjc58bu4vYBA7SmB2E6clDLm
 2glllflsLe74M1prfKPCN30notDyElnNJ7vFB3dGnMeaeGumY/tiJChpLKbR4gCRI98LfD8mVS2
 uDUQu1OqIH9pLzFCe5Gc7YfCz/mc7qnvIvgcba8Xkv5aae0bzcU1w2VUPsUnjwhLOJCNglgaPHr
 erM3a7kHTZQRZy9xugacZlGRy8jKFWZKzgv7nXFTuq2iCiVyqNrioXPMeBO6n5TDvfA2mLFUcG9
 cD+PvXp6pc++Z6+UbacbavtEluduccGqPsiyMjz32IQu4spYR8HiVuQciZlZ5auBUHPakmY8d0Z
 G9NGylMQyXK2zDJvlwTxcstA6NdG24dDFYdAJTUQKQVHf9GONlYNVGnsrQp6+AIyozsrOGnuXvb
 ySlX9os7Gzd1FRzY2y1sScSB/MYHdElbzB
X-Received: by 2002:a05:620a:a8d5:20b0:94a:a844:6481 with SMTP id
 af79cd13be357-94f11d04effmr932818785a.26.1797621323023; Fri, 18 Dec 2026
 11:15:23 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:15:22 -0800
In-Reply-To: <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-3-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:15:22 -0800
X-Gm-Features: Aa3M54oftJkTs53t1PSSRqK1dvXJ4k_wH4NuzqY_7-Z_vGzzyglNtnw_1W5RMDY
Message-ID: <CAC0gqY4UNqJGVV72pfDRLvBBMG0KmGGhpQter0KeB_aXdLWM9A@mail.gmail.com>
Subject: Re: [PATCH v8 03/42] drm/vkms: Protect configurations lists under RCU
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:52 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
>  	vkms_config_for_each_connector(vkmsdev->config, connector_cfg) {
> -		if (connector_cfg->connector == vkms_connector)
> -			status = vkms_config_connector_get_status(connector_cfg);
> +		if (connector_cfg->connector == vkms_connector) {
> +			scoped_guard(mutex, &vkmsdev->config->lock)
> +				status = vkms_config_connector_get_status(connector_cfg);
> +		}
>  	}

vkms_config_for_each_connector() is now list_for_each_entry_rcu(), so
walking it here without rcu_read_lock() or config->lock held will trigger
RCU list lockdep warnings across patches 03-27 until patch 28 removes this
loop. Also note that taking a mutex inside an RCU read-side section is not
allowed if we wrapped the loop in rcu_read_lock().

>  	vkms_destroy(default_config);
>  	vkms_config_destroy(default_config);
> +	rcu_barrier();
>  }

vkms_exit() still returns early on `if (!default_config) return;` above
this, so with create_default_dev=0 any queued call_rcu() callbacks from
ConfigFS (added in patches 15 and 35) can run after module unload.

Beyond that, RCU on the list heads only protects list membership, not the
strings and dynamically reallocated arrays added inside each item in
patches 15 and 23. Switching to the snapshot-at-enable model lets us drop
all of the RCU list handling and rcu_barrier() completely.

Thanks,
Mark
