Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFA6606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ftm6IH7k
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFABE10E5D8;
	Wed, 23 Dec 2026 11:06:02 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C2C3B10E5D8
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 11:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798023950;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=MWNyyNqjmOcWnmIffZtF1XYiVks4NBqgTNMtcKJEFHM=;
 b=ftm6IH7kmHBQ+cxxjYqOc7/XcTggF1SNgL0iUcjQezN8Z3uhCTL2WsHt9m+hA4Yf8kI2BF
 WuW2jLe3kxZCd+2kksPcNaJ+Ti+einyPJY7PwC78jvG6fkHR02eIr0SL7+Qp+82V6bZ1Cm
 Cx6LDvnoSQMNfPHg13wnJcsgMk/CwXc=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-315-q6glTyiYMRGUZtcC40hA4w-1; Wed, 23 Dec 2026 11:05:48 +0000
X-MC-Unique: q6glTyiYMRGUZtcC40hA4w-1
X-Mimecast-MFC-AGG-ID: q6glTyiYMRGUZtcC40hA4w_1798023947
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4f14b0ca432so97400f8f.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 03:05:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798023947; x=1798628747;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MWNyyNqjmOcWnmIffZtF1XYiVks4NBqgTNMtcKJEFHM=;
 b=K0my41kE1+kNbPgX40tuCf0JEZU6c3YvU8Hgffw/Gyee/BFth2YQ0MBslzT81jfGTc
 AoY/t6FfM0Kb29kQhOybPyJj+MRbvygDKI2WiKNidY88iTL7vvgdO5hp75MWperzkDOO
 PZfGNZ1CfU1d9PbiiX/0mG7EdScvlzm7/p/yWTyreodWQjhuFbOwEwADuMMfejRmm2g6
 MjSYqocSab+i2K7IGklynbwGXqRxoKzInbINhaZbCFNsv/X0gMVefbc5Yxg17vJR0+JO
 xtyZ/6n4qoyrtuMQ2Ks3DFNxi46DFnybEts6pOindDR0RrrcJ3jTmsFYCDo26B7W8jg3
 hKFQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEps7vE8E4aj6KpB3ka3627NOSy+caPewDdKImtIPX2bbPC2qcstU2e21HuxZsQWYoGu9g2E/nGRIg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGoixFywbNjUnByKTa9tZpaT4oR3b17Ll5xjAamjDhZwlU4JSas
 qvHD4/DpImLFlpBVkwaD3/lAxcWGbozmoeSUsGoGtXV/DCLS4YdLtyQbjVV/qEOSsJT+tCNjKp/
 fY3K8A+jCufVrCkGObTyicOR1tYaSeazZ/isK1ZeYLVBmrn5XzLoS8fWeBM5e9pFOmryBTQ==
X-Gm-Gg: AZFdTZeuQlfXGMV8Mrx97RVF5lNuRBRHOlRDt2J61bIRzRp37SbfC5faPM9PxUTrPem
 PTP1gwSpC/+St7R4gRUIwSmS2iluta4FEhlKjIpO3wRyf5fCdxJgqMeNzzNVTtI8SgeMVqp3SIS
 9VUwtlZwusWQLAQf6s95sDzLakTwZiFl7fvUHAQTOQqdOvJx7waoHWJrAsNGM1tL9/uKxWUMbYi
 HxXiEFW/BoXYcgR40CadF20CSFn+MGU6Pd+FIME/5QKoDmxXjTEKvjzqCiK6Q887Eqb2AmLxaO1
 +5z/zL6nZJ639T04ryXNUuHd7Njv/RtLOaQ+dcDQkVWOeaD/KBK5sZ/yBn83pQVj3W23iP72imx
 hscLouzM7ec9dr6kDGex5Efgsz6D2ApXJGqd00uuu3qAGK6RDmeIV4Tpoy8ltndPNPSi5acdHbp
 kHcfEkff6mUQIRTciXELkefKfQx4aWLrPGeRmzM0GDlLf/RHzgJw==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id
 5b1f17b1804b1-4bdcf8bb3e6mr104573825e9.31.1798023946765; 
 Wed, 23 Dec 2026 03:05:46 -0800 (PST)
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id
 5b1f17b1804b1-4bdcf8bb3e6mr104573325e9.31.1798023946168; 
 Wed, 23 Dec 2026 03:05:46 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb0dd40a5sm310526455e9.1.2026.12.23.03.05.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 03:05:45 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Albert Esteve <aesteve@redhat.com>
Cc: linux-kernel@vger.kernel.org, David Airlie <airlied@gmail.com>, Maarten
 Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann
 <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2] drm/ssd130x: Use DRM_SIMPLE_MODE() macro to set the
 drm_display_mode
In-Reply-To: <CADSE00+H9qmJHfGbDmY1ijmNvqj4n+TBjRQs=5Og8kfixcYsgg@mail.gmail.com>
References: <20261221155752.2331589-1-javierm@redhat.com>
 <CADSE00+H9qmJHfGbDmY1ijmNvqj4n+TBjRQs=5Og8kfixcYsgg@mail.gmail.com>
Date: Wed, 23 Dec 2026 12:05:44 +0100
Message-ID: <xlv1wlp0mf3r.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Hc-vdyryyNjnx2AbFlZiMLA-DDnfGslSeC5ip2BPQns_1798023947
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Albert Esteve <aesteve@redhat.com> writes:

> On Mon, Dec 21, 2026 at 4:58=E2=80=AFPM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>>
>> The driver is basically open coding exactly what the macro already does,
>> so just use that instead. No functional changes.
>>
>> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> Reviewed-by: Albert Esteve <aesteve@redhat.com>
>
> Thanks!
>

Pushed to drm-misc (drm-misc-next). Thanks!

--=20
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
