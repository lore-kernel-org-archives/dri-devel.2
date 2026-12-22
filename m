Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F529606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4gfwiP4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D0A110E3C1;
	Wed, 23 Dec 2026 08:45:28 +0000 (UTC)
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com
 [209.85.214.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22CD510EDFD
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:21:54 +0000 (UTC)
Received: by mail-pl1-f177.google.com with SMTP id
 d9443c01a7336-2f717c96531so4681565ad.3
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:21:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797934914; cv=none;
 d=google.com; s=arc-20260327;
 b=E9xIR65Y0iFFZmPG3olQn7Lfp56ct8AMl49fvxQUz6B5FBoG5SlbRy3DW/B9HDMfe/
 dIcXMaaUqQB5Wq9MCFc4LZA69Ey3PmLf8KmFlkvozyBANIa4P8PMK/4g1/TzeNDYYrTv
 0UXyKp4CObw2NllMqvefgTbWvaIvtageUC898D45L9mApWcuyc79rWGSgjKzNH0Ve/5g
 8xqCNuXdOUebD9ZhgkqjO74KD/SlkuxLxzGlSIozpN0Wz6tunVxRENYfLNwuBc7zfgIu
 0z5tLOewdzVDZd/UmaNxW3XQhbdbYbxSa7GE+h989Zmyygg9fTlfFfp1lpTZUdjwqn9N
 5mtw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=VFmbWMmya0uq7D+I0qSUcbmzXS9SwXA8DpKKNYCQQgg=;
 fh=X4w9kFM9QcrwfhDx6C5g+VC8uFmWVPs/OXE0+ZLGHKs=;
 b=gDE3lG3lt96zCfK6waNX6Y+Zd1dTWQbgRK/1K1gIII7gEVLLpgsSClBdQjM1JnslFg
 2+fzZ6hIQnFSnBCMm2xqJNq85YxVgBCKfw0/f2hN3xsGwxEuTwGys5p67SFY099E9ZSF
 udClR563IuyqgAPb5TaQK+GB/uBintUXkEaR/l5rLHOmESlgu1DxCoOD0A+6dkWslCn0
 I5W0/3fL3ZVmIaWJDkdXtwZtwyfPmLRe/Rr8I1Y1djTeZdmK3QbaBmia2ny5YqHJaOyx
 oMc8kdhT80fIu3kjr5SzOndZ+4XqgdnQVUpbD5yd7v1bkLiq1V1Jdw1ZRnriYdMZLzth
 cyEg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797934914; x=1798539714; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VFmbWMmya0uq7D+I0qSUcbmzXS9SwXA8DpKKNYCQQgg=;
 b=F4gfwiP4ev+aoAlNyIL1yAgUWD549Pf2bc/wCi2FADqoOII45PtYn96qGepyc/am5W
 VS+YtGPPKNyPnE/y7OZ/360YxvMRGbOf/D9iCtkTg89sBpVh1OZwnN9JqmP2F2OXIjSL
 m7DCFpFRsHLtwwEsv1Xg9uNAaPzzWmKCtdLRLbztF9a3+EjmAkqHP8y78EHV36+4fyaB
 iykoTFl0fR2mrgE8zrFfmRhtU86Bb3l8x6zvIa0InGfuryoNbiyfYRhTv1QKtRn54o+M
 X2XtBPSrQedmxmbLeE2hjlcMdsfZ9sbXdw+PZavkbF2XuyFqjT9SMpvBg7PblKpaA97G
 D72Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797934914; x=1798539714;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VFmbWMmya0uq7D+I0qSUcbmzXS9SwXA8DpKKNYCQQgg=;
 b=MVqLaobjduPlLCY4jxlMc6MrtoAJNORPXJx0DpE4eD/F7Dt/50V+D2t0alGJTjOZqu
 uc8rrWYzrjPfzmUcEiLzrrhD7T0d92I1AOaMKPJsRcf5j1ogDBgn/erzYTNXWC26nbUj
 wuPhBRsqNWdvqf+DYM6ZxAK0A5G1P30snATt7rXU2MaWxmCsstaQ+VTL1F9rqwfav23c
 GDFd6nsW3EXmBldmmerm5X91FDq2m/WEQVuUZZzC0BV2RxqPs2jiEVl+rpOGB96s4VvV
 kCqoJEl0gtvnfF64PYirAXVEJbDy/FX4C17t7ydHuZfkOimWhP+asOpcz+yX0XkapBNi
 RZEQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGeuoFWg/sqXUTDEAYB2xYHh8qVkHgbxl6DLR6SuvlL4wrlaH3aQkDdmiY9K9ZfFWT0k8V34VgebbE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFNzyt/dcOQbQ3BUeNoucZJwLIwMeIAi/SIC8PLadmK8n34IA1W
 vOAta+2LAqFY5W1aBBVycVR9J+jaha1bGIIjy2NaIdqnrVf12XYyLkA7aUIKJKzbrtlsAJY5o5j
 aT0X7FPQRnJhfU3JA7uWHyyLp1jaQ8rU=
X-Gm-Gg: AZFdTZcQ+Om7AdAkazyuibgbC+zjdIw9X3wSjbla8yawMSeM4F5eg7R+6IDoWn1d+MS
 jy38Ms8cgUBMZQ8Mff0zJ+xzW11YHEmUStm83amqmdN5So5Dz+Q4S6s++tZaMdwt4vy7atn+d82
 srsnmuZuw7H7tUdLR5ARGKbu/DksFkisLkx/2drSzpWTdAkJX15XjCa/M57HkDIFUOfQPyXIF43
 le7Z6U2es7kFCZc+QUbCltRsRGm366dwluIjIySbHde5L53tuo5v7hhdNW52sOl7zhwwKIiXSvo
 8+jhddzq5Zpfa+7Rtgz3dlGX4vI4yVNuq/1TeXdOz1T1Z5VL78tM2wmFu8H4yp+rLBjOjZfoAC2
 OfQAkxAS4KIDHB61H6SenZR3FZ2PHO1/02lnNpd4OUiVrC0S+iNTmtk0aaA==
X-Received: by 2002:a17:902:ce8d:b0:2f7:31f2:4815 with SMTP id
 d9443c01a7336-2f772159a1dmr13112445ad.51.1797934913144; Tue, 22 Dec 2026
 02:21:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
In-Reply-To: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
From: Yu Steven <stevenyu.supreme@gmail.com>
Date: Tue, 22 Dec 2026 18:21:41 +0800
X-Gm-Features: Aa3M54rfr2h1L2RXRuwqDLdSDISBa0Hax2bsDJGIaJ9kL3n3vOvqbg-dUX0UdFs
Message-ID: <CAAkOUWdm-WHrHxfEU1GkLHLKTFQPnLsCNbZprZ+DM3QbYHLRnA@mail.gmail.com>
Subject: Re: [PATCH] drm/tests: connector: Don't tear down the dynamic
 connector twice
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>
Cc: Imre Deak <imre.deak@intel.com>, dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="000000000000d3c9de0663365785"
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000d3c9de0663365785
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi maintainers,

Gentle ping on this patch. Please let me know if any changes are needed.

Thanks,
Che-Wei

Che-Wei Yu <stevenyu.supreme@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=9C=881=
3=E6=97=A5=E9=80=B1=E6=97=A5 =E4=B8=8B=E5=8D=884:00=E5=AF=AB=E9=81=93=EF=BC=
=9A

> drm_test_connector_dynamic_register_cleanup() unregisters and puts the
> test connector, unregisters the device, and then calls
> drm_test_connector_dynamic_register_early_cleanup(), which unregisters
> and puts the same connector again.
>
> The first drm_connector_put() drops the last reference, so the
> connector's ->destroy hook, drm_connector_cleanup(), destroys
> connector->mutex and clears the structure. The second
> drm_connector_unregister() then locks the destroyed mutex. With
> CONFIG_DEBUG_MUTEXES this triggers:
>
>   DEBUG_LOCKS_WARN_ON(lock->magic !=3D lock)
>   WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x1072/0x29a0
>
> in the cleanup of the first drm_connector_dynamic_register test case.
> The warning also turns off lockdep for the rest of the boot, so lock
> issues in the KUnit suites that run afterwards go unreported.
>
> Remove the redundant call to
> drm_test_connector_dynamic_register_early_cleanup().
>
> Found by running the DRM KUnit tests under KASAN and lockdep with the
> help of an AI coding assistant.
>
> Fixes: 9ce43bba6569 ("drm/tests: Add tests for
> drm_connector_dynamic_init()/register()")
> Signed-off-by: Che-Wei Yu <stevenyu.supreme@gmail.com>
> ---
>  drivers/gpu/drm/tests/drm_connector_test.c | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/tests/drm_connector_test.c
> b/drivers/gpu/drm/tests/drm_connector_test.c
> index 2856294bafd..88ad6a94fe1 100644
> --- a/drivers/gpu/drm/tests/drm_connector_test.c
> +++ b/drivers/gpu/drm/tests/drm_connector_test.c
> @@ -513,8 +513,6 @@ static void
> drm_test_connector_dynamic_register_cleanup(struct kunit *test)
>         drm_connector_put(&priv->connector);
>
>         drm_dev_unregister(dev);
> -
> -       drm_test_connector_dynamic_register_early_cleanup(test);
>  }
>
>  static void drm_test_drm_connector_dynamic_register_on_list(struct kunit
> *test)
> --
> 2.53.0
>
>

--000000000000d3c9de0663365785
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi maintainers,<br><br>Gentle ping on this patch. Please l=
et me know if any changes are needed.<br><br>Thanks,<br>Che-Wei</div><br><d=
iv class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gm=
ail_attr">Che-Wei Yu &lt;<a href=3D"mailto:stevenyu.supreme@gmail.com">stev=
enyu.supreme@gmail.com</a>&gt; =E6=96=BC 2026=E5=B9=B412=E6=9C=8813=E6=97=
=A5=E9=80=B1=E6=97=A5 =E4=B8=8B=E5=8D=884:00=E5=AF=AB=E9=81=93=EF=BC=9A<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex">drm_test_connector_=
dynamic_register_cleanup() unregisters and puts the<br>
test connector, unregisters the device, and then calls<br>
drm_test_connector_dynamic_register_early_cleanup(), which unregisters<br>
and puts the same connector again.<br>
<br>
The first drm_connector_put() drops the last reference, so the<br>
connector&#39;s -&gt;destroy hook, drm_connector_cleanup(), destroys<br>
connector-&gt;mutex and clears the structure. The second<br>
drm_connector_unregister() then locks the destroyed mutex. With<br>
CONFIG_DEBUG_MUTEXES this triggers:<br>
<br>
=C2=A0 DEBUG_LOCKS_WARN_ON(lock-&gt;magic !=3D lock)<br>
=C2=A0 WARNING: kernel/locking/mutex.c:625 at __mutex_lock+0x1072/0x29a0<br=
>
<br>
in the cleanup of the first drm_connector_dynamic_register test case.<br>
The warning also turns off lockdep for the rest of the boot, so lock<br>
issues in the KUnit suites that run afterwards go unreported.<br>
<br>
Remove the redundant call to<br>
drm_test_connector_dynamic_register_early_cleanup().<br>
<br>
Found by running the DRM KUnit tests under KASAN and lockdep with the<br>
help of an AI coding assistant.<br>
<br>
Fixes: 9ce43bba6569 (&quot;drm/tests: Add tests for drm_connector_dynamic_i=
nit()/register()&quot;)<br>
Signed-off-by: Che-Wei Yu &lt;<a href=3D"mailto:stevenyu.supreme@gmail.com"=
 target=3D"_blank">stevenyu.supreme@gmail.com</a>&gt;<br>
---<br>
=C2=A0drivers/gpu/drm/tests/drm_connector_test.c | 2 --<br>
=C2=A01 file changed, 2 deletions(-)<br>
<br>
diff --git a/drivers/gpu/drm/tests/drm_connector_test.c b/drivers/gpu/drm/t=
ests/drm_connector_test.c<br>
index 2856294bafd..88ad6a94fe1 100644<br>
--- a/drivers/gpu/drm/tests/drm_connector_test.c<br>
+++ b/drivers/gpu/drm/tests/drm_connector_test.c<br>
@@ -513,8 +513,6 @@ static void drm_test_connector_dynamic_register_cleanup=
(struct kunit *test)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 drm_connector_put(&amp;priv-&gt;connector);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 drm_dev_unregister(dev);<br>
-<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0drm_test_connector_dynamic_register_early_clean=
up(test);<br>
=C2=A0}<br>
<br>
=C2=A0static void drm_test_drm_connector_dynamic_register_on_list(struct ku=
nit *test)<br>
-- <br>
2.53.0<br>
<br>
</blockquote></div>

--000000000000d3c9de0663365785--
