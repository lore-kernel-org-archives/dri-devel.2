Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EEF606A322
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 14:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JsHh/d26
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5270B10F528;
	Tue,  1 Dec 2026 14:00:06 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8704E10F528
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 14:00:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796133599;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=XsNY3wCr8T4vlwYYw1QbEMAQNcNf7Ac/go2uvWi6MI8=;
 b=JsHh/d26fQS7uaf4B6eQ+0zn6IF6iQrUigHrkZ89ndKPun1F0B5g82P8qUlKg63n/sHr8j
 oNgs1JYGjdVPLkGDW209nT3gKN7VVJzcQt/w88IpqQBKa44yeezSZwbf5rWNAUjGVfwA8l
 1xtYqDHLOJ0rNyn7ARuSU0ukuGcy7Ys=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-98-_oTE-qGJMyiyGvM1dnskJw-1; Tue, 1 Dec 2026 13:59:57 +0000
X-MC-Unique: _oTE-qGJMyiyGvM1dnskJw-1
X-Mimecast-MFC-AGG-ID: _oTE-qGJMyiyGvM1dnskJw_1796133597
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4ad3d35e899so96435185e9.1
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 05:59:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133596; x=1796738396;
 h=content-type:mime-version:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XsNY3wCr8T4vlwYYw1QbEMAQNcNf7Ac/go2uvWi6MI8=;
 b=HcReTvYiqWBOtuzWdSqmW3fzbI6K+CAuT/fr5sLAG2o7y+Borkdk6+dFUyUyQrHItP
 LpsTNbadCs7bS3ax94uc8fk4ledLn4//TAhZk61Xbuu6swF25vb6Q0qzQNZAfEDmLU7N
 69Ehm+M7HlodncW8N+l0WLRajuWw4PZEc8Xx9AiftUsMc5Mam0jZcnXUVC+t0xkWCv+T
 ObWHsYPcmsYIt84m5y79Xb+voyQF0RYRz+FuoHAHpZfNFt/eH3cfeKl0fX/nGr4pr+bT
 XFoWTHKmrW0BEAo5wVcjKtDvO1VAw/lxSmz1JiVfvMjUx6ZydOhPyvOa439qGMzyj35L
 +kSA==
X-Forwarded-Encrypted: i=1;
 AL+hErErgAaw2u1JBnc3oH0U7hXrs4yUS2m7W2kNKFXgn6joqdDQtRGMP02vq/hj9TXrdC7bhoILN+pudTg=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/Z0wv8gvopP2Y6DJsXUS+9MOr+RBKUybvVYhzqrfmufmRZkqt1
 mOSd05K9XkaAvFWA0K97NsAI1bU2rD0PaKL2coa2Ok5coJkOW7ZaIUzpvmfvgylJxbFOf08M8Ip
 25WgmTR0DG/yheEIM/vRYN6rllFdjUzqoQW/IlFX8JmWDBWLWBfJ2pZxAQFUBF7vOPAmY5Q==
X-Gm-Gg: AZFdTZe1n9LjMkOEn/02wCtHBBkLij46443XV9vX8ys4F7J/xOJd08eKt6g2gjDGYQL
 1e/xQxQrmaThxCWHZmuGHEUn0kH9G5riobRpySJ0GsPEg0RSZUEXM1RzFViG7p1wPSWz16oAdNv
 C1shx+OPHRkoXcJ/HJ8l4bI0Kkkff/Dsw1NDJ6ix/5sOfEbsobUeJZeDis+OnYzMUpMxKYLyZ5O
 VueHqbfjmNDZ4H5GDnHCkjFXfyvRn1PhjhMdJKbL7C1kibCTdPPuEZE821KUU+7zYlLI2F1TzqS
 fHiqJkziNDpxIHfIQO4+MEy1GGPE0uJc+5vqCNzyPnEowYAv1CUFVoTnRUHJv5gH0Skx9ybrUV5
 wtQQUNZZtDHLnV2jF/5HLEwF7bATk3BrNPjsHCcoFcol1Mw6RgmVrMvjbQzQPXIPLAj7jU9vaY7
 UMTIIbl26U18DSk3HJl8mRa2rTQt4LjgxTsfsVbIo=
X-Received: by 2002:a05:600c:64c8:b0:4bb:68e5:b952 with SMTP id
 5b1f17b1804b1-4bb88819be1mr686745325e9.16.1796133596345; 
 Tue, 01 Dec 2026 05:59:56 -0800 (PST)
X-Received: by 2002:a05:600c:64c8:b0:4bb:68e5:b952 with SMTP id
 5b1f17b1804b1-4bb88819be1mr686744195e9.16.1796133595531; 
 Tue, 01 Dec 2026 05:59:55 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbb97e5356sm355998195e9.4.2026.12.01.05.59.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:59:55 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Icenowy Zheng <zhengxingda@iscas.ac.cn>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Simona Vetter <simona@ffwll.ch>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Joey Lu
 <a0987203069@gmail.com>, Han Gao <gaohan@iscas.ac.cn>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Icenowy
 Zheng <uwu@icenowy.me>
Cc: David Airlie <airlied@gmail.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>
Subject: Re: [PATCH v3 3/5] drm/verisilicon: nuke planes' atomic_enable hooks
In-Reply-To: <20261118153448.375639-4-zhengxingda@iscas.ac.cn>
References: <20261118153448.375639-1-zhengxingda@iscas.ac.cn>
 <20261118153448.375639-4-zhengxingda@iscas.ac.cn>
Date: Tue, 01 Dec 2026 14:59:54 +0100
Message-ID: <xlv1wlptp0dh.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: jSDcGi73X4XmiB_gczvt84gYKp-mkcXYlFy9fZukWpc_1796133597
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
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

Icenowy Zheng <zhengxingda@iscas.ac.cn> writes:

> The atomic_update hooks of both planes are just bailing out early when
> the planes are invisible, so it's reasonable to just remove these hooks
> and update the enabled state in atomic_update.
>
> This fixes the problem that invisible but enabled planes won't be
> shown when made visible, as pointed by Sashiko.
>
> Fixes: dbf21777caa8 ("drm: verisilicon: add a driver for Verisilicon display controllers")
> Fixes: 8c4ae2189125 ("drm: verisilicon: add support for cursor planes")
> Signed-off-by: Icenowy Zheng <zhengxingda@iscas.ac.cn>
> ---

Acked-by: Javier Martinez Canillas <javierm@redhat.com>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
