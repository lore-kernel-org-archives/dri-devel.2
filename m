Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4F05606A337
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 15:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cGyh8aQU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11241113819;
	Fri, 18 Dec 2026 15:38:38 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD7CB113819
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797608310;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lo9wZe1TDjJt2kRbDtErM0F2xx1jj54k7gwX0qCab0o=;
 b=cGyh8aQUwnXgiqRaDkZApBBKQRUy5Nuw/Ex6g3fkGmBbmhNCvj3pZc8cSP4qnxLOF6fY+f
 t7/a9KDgHkAI5un38WU0gtO6PBmU2RkNIuVDnXhJCz3czuKNfUFsBa6/PEYMEQjs5kH/t+
 Hzs2ey9V93ajy85IhEldQgCRjQhIS8g=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-201-WeTY3b4-NFOa2eIQMnteEw-1; Fri, 18 Dec 2026 15:38:28 +0000
X-MC-Unique: WeTY3b4-NFOa2eIQMnteEw-1
X-Mimecast-MFC-AGG-ID: WeTY3b4-NFOa2eIQMnteEw_1797608307
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bb818d8dcfso15244975e9.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 07:38:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797608307; x=1798213107;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lo9wZe1TDjJt2kRbDtErM0F2xx1jj54k7gwX0qCab0o=;
 b=bvhEFJV5iIuIXZShPF/sCLtymcIHYnHkxgKHFwPkai71ofPOnWaFve9xJtoEBfHw8O
 OPE3d1+vpWgkha+3bKKk/Arzj4u6jKIjLhOSmNfCPzOvVbL9jLbk3jMLbmSRR7KOQgFi
 Q9Ee0N0INDsFlKdjzmQQbIx8oZ4WvtjIMQwkqOZnq2Knzltp7KjAjLUJZR2aQLGBn+MK
 Uxkjth4Mosa45jVDk/e3T1enkrGM9/Owa0gwu9rI/EZn6D9rUD9zFhi0mzuOsOp4nI0F
 fPjPy1yzTUk7zjdcTsBzHLGkuDDRWiGq0n1BiokejSIGjtvxg0h5AJCpf0M01HUrHGxn
 onPw==
X-Forwarded-Encrypted: i=1;
 AL+hErF63cAzf/XdYO8L6ILl2+Dx6nkNuL7yjPDsyIN/m6rM34rRv9uZjnSKZeltrQVmyEtvtyxNjLInLoQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEl0zI5VaMZaYiSDgayMjdJUoPccNxhgZyULdVl4vjEnK0gqx9J
 nO7eKrlGL4W1+uzArGMJgzV/GNR/Nsl67YMzKMxn/K5KjVz92/Sde1JZw0X6Jf3bjUcEwtHA+nW
 o9Zo0bx4U/i+B8Qr9Wujp0AWDqudU4VREqVNx78rLM0D3HMsXXeJfdU1QgehbYFKny9Oqlg==
X-Gm-Gg: AZFdTZcygUvxwjPlcvHWODF7kQ5rwcJ3Xdu3DCeJQnXdpwPzLP8cYPwezZO9pg5SrX/
 qGYLLsHpRgp4Zv+mWC8BAhatfj60dFiabM1+Nq5QOC4sv2FVOTMDpHhwd56Bc2hvU653wtS8P4L
 Gh4ISYTrMrGifSY7pOB4Jy7ABZvC7vvuGSPGjnh+rXZBkZ4fFDzyzgJHilwpPk2aVF/aljyf+HT
 dS3921mXNHM98a7/ZL1cim5l7rGmc2biUbEWVM20M648S4zOlpSJ7ReE8U3fmB+vNCSNoDgssMi
 K/9TomA2wjdUgoxB22EM1sYvb5lVO/AxGUDAD5xA8DLf1mX/QV6Qkp2GgibvJmOu2ieJDsh43rv
 LOLavChqC9v2xUk+/ciWTp5RxfkEcV6J+s5fJZTp/B1CCcdF9n3uN91v93B1fSBbQRrNnZWOR4F
 YLCICPpWC9yCUJ5KR2MaQuelse0x82Zgz2VYQeRv3rIInCzOpcow==
X-Received: by 2002:a05:600c:34d6:b0:4bc:9068:fc5a with SMTP id
 5b1f17b1804b1-4bd9e114184mr106325375e9.19.1797608307272; 
 Fri, 18 Dec 2026 07:38:27 -0800 (PST)
X-Received: by 2002:a05:600c:34d6:b0:4bc:9068:fc5a with SMTP id
 5b1f17b1804b1-4bd9e114184mr106324715e9.19.1797608306718; 
 Fri, 18 Dec 2026 07:38:26 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a9581sm4181125e9.4.2026.12.18.07.38.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:38:26 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann
 <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
In-Reply-To: <CADSE00Kz+J_SdaMZq4se6pyhgH6j7p32pQtK6=_rF0jJNK8dKQ@mail.gmail.com>
References: <20261218144632.4102237-1-javierm@redhat.com>
 <CADSE00Kz+J_SdaMZq4se6pyhgH6j7p32pQtK6=_rF0jJNK8dKQ@mail.gmail.com>
Date: Fri, 18 Dec 2026 16:38:25 +0100
Message-ID: <xlv1cxqyoaz2.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: pI3HRWRf5DyYdsvq0V7d9JXIMxocIj2aFai9ePAkl5g_1797608307
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Albert Esteve <aesteve@redhat.com> writes:

Hello Albert,

> Hi,
>
> On Fri, Dec 18, 2026 at 3:46=E2=80=AFPM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>>
>> The driver is basically open coding exactly what the macro already does,
>> so just use that instead. No functional changes.
>>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>> ---

[...]

>>
>> -       mode->type =3D DRM_MODE_TYPE_DRIVER;
>> -       mode->clock =3D 1;
>> -       mode->hdisplay =3D ssd130x->width;
>> -       mode->htotal =3D ssd130x->width;
>> -       mode->hsync_start =3D ssd130x->width;
>> -       mode->hsync_end =3D ssd130x->width;
>> -       mode->vdisplay =3D ssd130x->height;
>> -       mode->vtotal =3D ssd130x->height;
>> -       mode->vsync_start =3D ssd130x->height;
>> -       mode->vsync_end =3D ssd130x->height;
>> -       mode->width_mm =3D 27;
>> -       mode->height_mm =3D 27;
>> +       ssd130x->mode =3D ssd130x_mode(ssd130x->width, ssd130x->height);
>
> Since this is the only user, you could avoid the function altogether
> and just do this:
>
> ```
> ssd130x->mode =3D {
>     DRM_SIMPLE_MODE(width, height, 27, 27),
> };
> ```
>

That makes sense indeed.

AFAIK a compound literal assignment needs an explicity type, so you meant:

       ssd130x->mode =3D (struct drm_display_mode){
              DRM_SIMPLE_MODE(ssd130x->width, ssd130x->height, 27, 27),
       };

> Or is there any other reason I'm not seeing?
>

No reason. I guess is just that this convention is not that used in DRM
(or at least I haven't seen it that much), and most drivers use helpers
even when there is a single user.

I like your suggestion though and will change in v2. Thanks!

> BR,
> Albert
>

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
