Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A849606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 23:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=darkrefraction-com.20260707.gappssmtp.com header.i=@darkrefraction-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=DL+oSnYY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BFAA710E19D;
	Wed, 23 Dec 2026 23:38:29 +0000 (UTC)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com
 [209.85.218.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60E3D10E581
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:38:23 +0000 (UTC)
Received: by mail-ej1-f48.google.com with SMTP id
 a640c23a62f3a-c56bf0629c1so430961566b.1
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 15:38:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798069102; cv=none;
 d=google.com; s=arc-20260327;
 b=GJgVpRK5n09GsB94c+Ev51JyT0fgbFdcAbeYjhJ40IOELQrHUTZQ+DEgQ93Lw+qSkD
 yfqPZB1ujHV/nbgs/E4XN6OaITEO9FbX/K5LgDj3oZ353K3AnrtAJmKoBO0X/O1hb/RP
 C9IntzwmmG3p+pmZNtQlJSMxe+ZRjCECNorQI0iqcvH7YS7SJrClNrIPNz5MEbFRzx8o
 A72EwldQJdg3UjCmkd4UjHuFMcJKzKw4EoeswfMta7lwhN/xc2rN5j1oJgcwn3NAI3jV
 q5x22hMpbx8ghUnrc5I286NIF8Ma4UnG08RliyYot4n2pjbJKPd7FFpNWWkbWyqlQam6
 VCQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
 fh=7OA5fRHfNTjfqZbYB5NIw+7h9Wv2bR9sJWDKRFiZR0c=;
 b=i0UeYz7MBzXH+zhKW0EOowWpxGODcPl1VU1lwPwIw95NpgiJmhvos0XCYurFHQ5Dsl
 H/cagkow7lqRO2aOri2ODN4ErTQiHcCBvGxTYFnWbpKbjLedfGKwDdNJOSP+20sUHICQ
 h0v+t41clZ2Z2Q8JtHN1MzHyQbjP5hQToJBVHr7Mmuho2OFGxfPluSKKK/TIh41CyTi5
 30C/r3pKu56yXXSLM1FGJ2U1A1Xjajq8mXaUYMpfGEVhA9Bb9mp+nr4CHuZZZ9OTTSrR
 KfKBSpUeyt/Rk46khRPr3jCS1Cb84mhaHM2ZJlWXNw2hOAZ7s+Jq2lcC7WLSgKeTrmsF
 cbuw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=darkrefraction-com.20260707.gappssmtp.com; s=20260707; t=1798069102;
 x=1798673902; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
 b=DL+oSnYYUwYs8u8nq/ACIjb2bRzgZi0rmiUpHL0PEyymyB9NOFNFf2Nh3e14/4TK5K
 7FzaVVeDAD7M1HZNnFkuPq5imJKWE3/nHlR1Ftl4FkK0kmXHHf6rLfpHKBMCAhzsdTbB
 A825daKJRJOu/YUN1ILBPRwzhZPKzbNxq6YHtByHgUnPqa7uFSxWEMzHgbXwOJQn05Vo
 fQxUFSSiAGsmpm+EcSzZWXAaxICbJr2jQXg0yg/Ea8dw/uEXkJrOQtUryBcQTK1eizkJ
 dUQPJzYWVm4bc982CnBOYlfDxyWuKByZ6ql7lp139765AgwEwq9OqfUms/1ER6QcyAt8
 PaMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798069102; x=1798673902;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Msfl8VLfbqnoObOsSccCf94UTk5LmONvDmBMSERADlU=;
 b=Y/eY02wAf27U3Kux21pABl1AmddZZoAki5YqgrsR6UzsMIa8RZAqdIBu/yz1rJFOvS
 HBZwVkbddOhQ2LdgDpCIBe7aM3buOeeQhMDyaa3JvxYIcFdhS5+aXJDu6oajnL2+sYSW
 YHcjbEeq4hC6THca4m9mekbFl5jxH6GUQygBrMvVQIyFjZ4ZEO9ZPy3/Ra+KJVU12TqH
 goCbB+aLpfPe+HPXgdGs6B4/DPhAmHK6OmYSSTpkYozdxIIkT5+91vXLlypfh6JCQY+c
 KB6SjtPbF2RYkbFVOIrcG9k5UsIWQN610OLgbY6gFjQq+BlYWoR52WmWYqMlfgXBbtZ9
 dJlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH4uCAH4OVEWkITf4YNmhYaJGpDwIVWnClntb6vXVBN60xzvL7i3CxsE+fv2w4olY9ASqmbgnVXEcw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHRSOd00w17FXt3yxaFgSKK5p04EraOlSCAgz9URlQdkXHpeomH
 6bFXSmkwYCC14NXcFjQ21HTV33j2PVZIitbeE9EANwOJoIkGsggsjzGWEz4bjAUYPrU8c26e3E8
 XgTOygziveJwTgcFFyVAXGz6d/bOjEIbnVmSyei7faw==
X-Gm-Gg: AZFdTZdJaMCiqHvJGg6GWMQ7Vh2tWYb/y7ZD7cOUOjjvy8wf+Eik3vvDlYJP9a/EII2
 5gZpXu9V1+7ekBy34lO24/izyqlW/A658PJ+CyCg++0oXniC4fkBK/MonTd6+3kjaEJsudiS8QM
 oJA8EDPAtgPKt8b9oKDyu4rUfRfxDLBiLqQJ6Pj6aZ1z1uH2XEbaH83ER8NOLRj1LoI8Z9Ai7Sy
 Wu7gZV/u94qcy2EMxUCmM9obk1nL/syu8l/TV5AKeXRidc4DvOaIm6lD/5s+gmKdcpmizqaNLVE
 BVNqTeVilbrYn6Z2nf6BxHolzqIWYjNowEGA1VrGps8xAY0oAVa3bUox21O/HLzYLrlzCL0b1QT
 hrtgAgvvjTiVc/fOuNymgF7cjL4YOfBq3Ax93fe2mBf8D8XNiPTsJargiuoHbYJWVLbDQcYYSaL
 MkD3nFQr2GbAvoYA93lnWmD8xumVkkh7RabY4h
X-Received: by 2002:a17:907:7d11:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c59e12c22b5mr556755666b.16.1798069101520; Wed, 23 Dec 2026
 15:38:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAG_2M5_4iW0rsveq58qDRN0ZEhK-9fx33qrqVSCsi8XzzvPk1w@mail.gmail.com>
 <CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com>
In-Reply-To: <CAG_2M58V4-poYfO6vxyXv7OMemj8_iRC3TurzjEnWpUPEm0HxQ@mail.gmail.com>
From: M Henning <mhenning@darkrefraction.com>
Date: Wed, 23 Dec 2026 18:37:55 -0500
X-Gm-Features: Aa3M54pipbsXbGtr7FCEf-IdDvujlX9mPkNMpjp1Ne4cs4ZF-pF2HrcDkmi5Bhc
Message-ID: <CAAgWFh1SoOxUF0KLURqLT64p+d2w8TJUisFGVftx==NjPLvekg@mail.gmail.com>
Subject: Re: [RFC PATCH 00/13] drm/nouveau: GK107 suspend/resume corruption on
 MacBookPro10, 1
To: John Syne <john3909@gmail.com>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 lyude.paul@maintainer.cc, dakr@kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 6:19=E2=80=AFAM John Syne <john3909@gmail.com> wrot=
e:
> I would appreciate guidance on the intended contract between VM_BIND
> image kinds and TTM migration, especially for a BO containing ranges
> mapped with different kinds. Should migration preserve a raw layout
> regardless of image aliases, or should NVK ensure matching backing
> kinds on this hardware? ...

The kernel needs to preserve the contents of the buffer correctly
regardless of aliases. In general, aliasing cannot be avoided in
userspace because vulkan puts aliasing in control of the application.
