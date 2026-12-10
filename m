Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2BC606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pFTOyaHv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2E28310ED61;
	Thu, 10 Dec 2026 17:25:24 +0000 (UTC)
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com
 [209.85.210.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8089510ED61
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 17:25:17 +0000 (UTC)
Received: by mail-ot1-f41.google.com with SMTP id
 46e09a7af769-86445073d84so9908a34.2
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 09:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796923516; cv=none;
 d=google.com; s=arc-20260327;
 b=ZM2XZ3L/lvG/CeroL9FYOMiP1DdXvgPTG06VrvhxKnEZY8XiVODUlAy5HonKo9cOew
 uJ0ephri8eTXJrlITiAUUUVbXW+q4J2rRfHnO+M8DDXZQDmGAO1ILcyw8cwFYYqxelrP
 iYxs3nwBCt3Ml4R2L2gV5FKFJI1crd3a90jDkNltpGpP8ZhkB9xL34PMHjkIb2PM1L1V
 uWZI3+1V7xT/oc1bro7Rxsd1cD67YinBkaXvfc3hWzMFbBDQaEinnHdbW6bxKHycCtal
 DSkvU1SQy6O2wKvJsqeMYrSa3pCmXU+9TAuLyvWay9QX92DcOOVKgeMz92Gbr+ep2L4N
 FoKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
 fh=322jbUWkE8mrArKfBNqqodAEyKu5jHUYiEq9BMPp+jU=;
 b=oW0XxIhvUsB8AjO3sbIio32BE4x9JvN0P3ZuX+GN+14L1KAHMqpdsxD7SYv0HSuqew
 yW3OnNRyRtF9tR1ycn5ln/d//3ldFv2LLP2jFOwZQrPuaOOBoKJF6EwMyL74QCz1Dq6c
 Y3AqpMxHWDBpz5sIWC0HsCf9gf/i6GC7FW4j8IJSVzAxEx056V7oFxCAyq+N2C3RVJZV
 nOGsSJPn/d0aHggut8Xawul2yZfnj660bfQKotSozBQyLOOL85V7oY/l7N+Oz8T8L7Bs
 J8BSsWfhfo8yOmSkwIdojnCziu1jnFEdq1z4dKiixQRBBwyiXrf7CMXZ2I1ZKytNZj51
 6iug==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796923516; x=1797528316; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
 b=pFTOyaHvnk53AQ7hP77Zud4ytoS0hvFi0SjMVGLuDN65y7peZl8Aqz5QCOyyt1F9S2
 HRXmUIuBhKqUxO/R8WX+006YrqqZbSHdeo2cvzY2aWLTPEOBOIEZxs0ZGxzLGC0MAmL8
 bUKOjSdS6rsD0afHNSUnmRSacj16Kj8SPwZAbl4QGST/Q2fbylGuoGWAmUMxZ2FYOqPf
 svNPvYsl26+dKEQ3J6L7LGV9Zj3T0u0APlfrXcwPVmR7Xv1G9r+ki1XhVqcTwlAgIP2G
 6QzIJJ1h22G6aJLCUSRcYY4ookGASM/CLN0YcpErV9Qp65iaQkrSAAOQtXKYCtvVo+V2
 8Hyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796923516; x=1797528316;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+VtNXzU08OyprSwgKA0fnRajeLKtXyFdXVUVMYsiYNs=;
 b=BlZmYJ5DkoRvntnRDywa/DGGug7HSO7t0o22oKm63cz0gJBFnKtgtxHKLCk54hIkKB
 ckoX41x+OgxYwS+AUEc/k8r/jlW/ir6PV85lU7lr6iseBjmMLYUYaESoC2yeaEJym2i6
 ZSAp6vgcxpdsfkoYJ5hjN7+np7VvvtS5WzA8s8fL3dMUKQ4eJtOQwwqeElpVyEsXBUX7
 SIg467taTXw/vAe1fMF/SC/O2QTKVbJvkLqW6shdTGDPD4/ScjLp/3Lq5L39bEs0Fni8
 GnzYFKP0GFAJrsWKfdzcfE2Xwf6J6WhgaEG8g+Pa3XC/kOCmqXO6lmtNmZ4anjzD/bvi
 6LBQ==
X-Forwarded-Encrypted: i=1;
 AL+hErES0aXB6vsWq8bVcxSZ/DXi0bULN89QbJ8d6iaVQk5aCGB2mc1aCF0UVdf0sGYHN+8Um1m4hS+w3F0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8bWU22y6O5kNufsYEjmxHd7gal2GS3T0lU+k1gWio+RTR9t5C9
 EWD8MdPxvj9KVfgvnsAXIOWIOSYy/bQIg9epobkrQGozfVlY7N5nd6HxVf89CiXP9eBaWNwX1pl
 QjzhaDT6FGaUWbYUU+CZx2jaaIW1gVH8=
X-Gm-Gg: AZFdTZcRQWwgyAGQw6SUx3JtVS677EJnqmeKolGwONojJoA13BItFW7w3sETYCeQC+F
 jsRIsQiahDvM41B1qVtCbaoEWdCLUzIHqn1aTGDwHTXKKqj4BWhDgIUOD4bSpzJS5qIr6a9KSni
 YDBaRSlarTo/0cnEeigv6jx9mAxUHPCQXOP41F+q7ZsqozBlNTi337+v3VYiu8ZV9+16oSqkgXg
 QDt0OVx9arCAtIW0P2sI3/fruA9kE2iI/GNmyMFnkeZy8FvNKu2aYbvTUTUTrgqnc9Q8xGhDF9L
 Pm4I/Q2BZ3ruq/Tj9lZS7Tuq0F9dtf8dubl9Iu/ahZaCl9/y+2ZFJZaL/tz5uqh3OH28U/50Exf
 sMl4NA3Z1/gLzkl4PYPPTTwAxZ9QbZrQrxZIwOqIb3GgPWhqfJ4xDcyFzTPY4VEN1iOWtNJtp71
 kuC5frKhg8zUxEq3Q1i1OSPvXvxXZk4meRKTiwTRHu0D04HYv1B79ljjQ3OUg=
X-Received: by 2002:a05:6820:c0c3:20b0:6d4:d6ba:c744 with SMTP id
 006d021491bc7-71c30a1e05bmr4767562eaf.0.1796923516339; Thu, 10 Dec 2026
 09:25:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <axq3MliwtNjjHPNt@sirena.org.uk>
 <781e98e3-6e0f-4d2d-b454-cc8f30eb4095@foss.st.com>
 <b160bcb0-0e96-4143-aeb6-3819f9862558@sirena.org.uk>
 <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
In-Reply-To: <DNH60F4TZ6TI.3OX2QI54XIKY1@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 10 Dec 2026 12:25:03 -0500
X-Gm-Features: Aa3M54q5_mcZkTZVzqof-k1n9lGedEVMaRn7vtlbmAtiGpolkkYanproAtbVpfY
Message-ID: <CADnq5_MUUXRSkN_BbG=xa=Mdq7SvE5HmRc1oK6Avn5LmNcwYdw@mail.gmail.com>
Subject: Re: linux-next: manual merge of the drm-tip tree with the drm tree
To: Danilo Krummrich <dakr@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>,
 Dave Airlie <airlied@redhat.com>, DRI <dri-devel@lists.freedesktop.org>, 
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Pengpeng Hou <hppiscas@163.com>, Alex Deucher <alexander.deucher@amd.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

+ Harry, Leo

On Thu, Dec 10, 2026 at 10:51=E2=80=AFAM Danilo Krummrich <dakr@kernel.org>=
 wrote:
>
> (Cc: Alex)
>
> On Thu Dec 10, 2026 at 3:56 PM CET, Mark Brown wrote:
> > On Thu, Dec 10, 2026 at 03:51:17PM +0100, Raphael Gallais-Pou wrote:
> >> On 12/10/26 15:29, Mark Brown wrote:
> >
> >> > from the drm-tip tree.  This went wose than I'd hoped, I think I mig=
ht
> >> > merge drm-tip before drm tomorrow, that seems more likely to DTRT.
> >
> >> I'm truly sorry for this trouble.
> >> I don't recall having merge conflict when I push onto drm-misc-fixes e=
arlier
> >> this week, which is odd considering your conflict.
> >
> >> If there anything that I can do to help ?
> >
> > This should all be sorted out by the transition to the drm-tip tree onc=
e
> > that's completed I think, it just looks like a typical noisy DRM confli=
ct.
>
> Ok, so this is an interesting one. In your previous reply [1] in the othe=
r
> thread you mentioned:
>
>         drm-tip is actually just after drm currently but I expect it'll w=
ork out
>         until drm gets dropped.
>
> Considering this, I can reconstruct this conflict.  The actual conflict i=
s
> between drm-fixes and drm.  drm-tip already has a resolution for this.
>
> Now, since you merge drm-tip *after* drm, you already have your own resol=
ution
> of the conflict, and since your resolution and the resolution in drm-tip =
differ,
> you get this conflict.
>
> If you move drm-tip before drm (or just remove drm; Dave please ACK) you
> shouldn't see any conflict for this at all.
>
> That said, I'm not entirely sure the resolution in drm-tip is correct.
>
> @Alex: To me it looks like Mark's resolution is correct, can you please d=
ouble
> check the resolution in drm-tip? If I got this right, it should be commit
> dab95b94f727 ("2026y-11m-25d-14h-36m-36s UTC: drm-tip rerere cache update=
") that
> carries your resolution.

I don't recall running into this myself, but I went ahead and reverted
that and redid the resolution.  Seems correct.

Alex

>
> Thanks,
> Danilo
>
> [1] https://lore.kernel.org/dri-devel/2f2a886e-4d28-40ee-aa21-163425a73bb=
9@sirena.org.uk/
