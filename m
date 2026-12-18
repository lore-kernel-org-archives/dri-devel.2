Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC53606A333
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 17:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJEbYG4o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 44A0210E12B;
	Fri, 18 Dec 2026 17:15:23 +0000 (UTC)
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com
 [209.85.219.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0E4DB10E12B
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 17:15:17 +0000 (UTC)
Received: by mail-qv1-f46.google.com with SMTP id
 6a1803df08f44-9243d1d479dso17731126d6.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 09:15:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614116; cv=none;
 d=google.com; s=arc-20260327;
 b=mqIL38j6bmLKw+KC9LnxppSRExUP3mkhW5NqAOMWUUxH9/OtPPgqxtIAXhi7oU+5Qj
 rGf0ZxI2kQjuf/Hrh8qvDZNG4oXE/vkNd97eNwvydX1XTVQ5X+OTj+U121zG+glzIV5q
 uaSFHIvyud2z/CAv+eeDxjrwZvwf21x70iTz6m5zXMIwS1p9IhzC51o2HSfg6VKdUCnK
 P7s1InI7UO5nFPAPmgel+WoIM5tNEvOyKujuZ3jJ2PJvNjNHpkYpy+ONwnh5dhGC1jRK
 WgIYcKlQhQpnCNPi3xtwZ8NYbiq0j8WndX1j7YWw2EO1jqLFUVsCgTyC3rwtHp8I10Zc
 CNmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
 :from:dkim-signature;
 bh=oUS+kS8cLloupTzQ4AU4ePvVd+gYNqUYJhlAr6y8FOk=;
 fh=i7WAxpLFMa7TPc9CfBD4KP4sWwdyGEl/cPibG1byNN4=;
 b=gLhDe+L085F+4ExvvqTY8GQWPLSqYf9pYNGYnFzIsQVhGB/CJjwFlAipljKmo1TQaF
 ck9ly8cZoPPmmv/VBNOSvTng4MERuPxTjy7SPOyYL248Y2jORm5jx9SdtCX5GPLv4XWq
 s3dw0qe6vm32td75g180El4WY1XZR9qW/V2zbaDlEmJETaThYvo1Vit5+aWe8Mv4STGR
 9Tq5plU5PDLwz+pPGaH6firu/NtmJGCgCD0ld7N2RWzZC5IpVe+qV3vti6MmPVkVq6YA
 TzZu7V8iQYlwLiq04uSESAKGQJhI7n2lIZ8N+dTPjlTBtdFXiysq3GIVaxF0S3uC9T4E
 B2AQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797614116; x=1798218916; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=oUS+kS8cLloupTzQ4AU4ePvVd+gYNqUYJhlAr6y8FOk=;
 b=FJEbYG4oVlfvhWA2OeBfTQZPq6Wc/pLaog6w20tac6bLuaEzPGu0dOrUkE3pdXGDoU
 lC/ItrCkh089Ejv6AYbjX2lYHrdh3CyAI9BrfKlmvO/bhInCZqpBp/l5EKYabstsh8JO
 zPsiPQhx9nGJSMc11Kx5LGZ4B4ehZH0p9iAZDFRfpgFfXGgK7P1TOhHwGkNDXMPKV5/9
 +xum2HKwgvWa/4ZFDHmDjYT3sbwsyCL92KbOcyD6Ce5ITQ+fjvpi2PI3QQMhwvgBpA/d
 kH6H5LT9foBhjGmgz4kf8g9mdWe+TVDg8NtG4h5aB1FJ4AOfi+N4lC4h462DyrGoP6+G
 emVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797614116; x=1798218916;
 h=content-type:cc:to:subject:message-id:date:mime-version:references
 :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oUS+kS8cLloupTzQ4AU4ePvVd+gYNqUYJhlAr6y8FOk=;
 b=lFiLj71ESs5ZMWyp5F13CrjWbUZBO/wHtovMeawxtQuwccZF6nMBG8NI53zyd257L4
 AFEQNGvsbSnjf6iZRmgrLMnH674oGBxE1FrGhqyf6IdcCKx0z6TvVc+N9uvR64cNvfSp
 C5QnmNM5U1rUpUkImyGK9syY4WyvoJrGm9T0r9Uqsho+AhwNZh0UMf+PsqfjsPG+p2EG
 cq7zvz5Tdf084OmSaQlUO3Hu98OU9y4AzXEMOBd7RRNS4xVGzDSzMyZ1wRybCWwKkhLh
 gsgJ34BtmcDP+Dr79Q3ij+AGv71BwtvdCQfRKn+mIyka+nHujcdqwOcIiBO57wTBW9a3
 hhIA==
X-Forwarded-Encrypted: i=1;
 AL+hErGEVHyWDuCixsYMni1BadsNSVApVp4Eyjw3mnq2iV2/oap83+6uQir+ZX0QPF3PMQJFTXX5AFKqBKQ=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhqtDdWPha4jMj+IcWjSTaM5nnWYgfj/lAtH08Aki/ZQj5Ll8s
 6x833baDEUwgb63YIVApj0aUAgQUmdCLnl1NJRkitGQFA8i9CEqL2bBpLIkCf0z/u/EpB9/ogGH
 f2Abrx+oV35pIFchXKrSdnkgSfTbyysw=
X-Gm-Gg: AZFdTZc5GQWJRzJ/9KGYlscO1pGQS1qrW7dWe2l8PGLkPG2NEuTXc3uPnXIiDGib1/L
 IDjGGih7WnQ3ru88yDn0uE/00PPoYyuAiyNq5c+PCvh7139ZRKhfXrUJ878pO9wQwcnscguqB9t
 zBPo9SdpYmiyKapt/6twNoof72uHmKahhVwk+obxE/274Sqf233kqQdNIQX2Ex/OFq/aJuYLO2I
 GMa3kpl+1MpcQJ0hFZfOCTuVZ4QRiTWK7rj+jig2gbC/8l9knnTB0wFyX+vtohJARdJStWa3+8N
 X8qECv+xEuUih8aLrQPG0jLGePj9xvVvGEG8vKYUHGa8YURXgS268BlBDwsEHDsIfFpeTWNiUtu
 Dl8YA2xgV6MIAlIdr/Py4jPi3/TsqgSyBXLl2tOzrZHXhKq25eLncT0K4wvHotvGeOAtUkt70zy
 9dqsQfMdQW4bpm0e7m8ZRQHIULc0CR04r2Oxy65MU=
X-Received: by 2002:a05:6214:ca5:b0:923:b451:b3f3 with SMTP id
 6a1803df08f44-924533af34emr117668496d6.42.1797614115667; Fri, 18 Dec 2026
 09:15:15 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 17:15:15 +0000
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 09:15:14 -0800
From: ukw2d <kromerx@gmail.com>
In-Reply-To: <20261207101920.1266774-1-navonjohnlukose@gmail.com>
References: <20261207101920.1266774-1-navonjohnlukose@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 17:15:15 +0000
X-Gm-Features: Aa3M54p5TtL72FXOEX9js3DujUf_IYKksEEPyQj8_Gkp9dggo1oQhIPVvCGVskM
Message-ID: <CA+hdmUPEJuzbnh07wdF92Xm6RfHjY5bxsNx6SJcevGqP4xR9-A@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
To: navonjohnlukose@gmail.com
Cc: talesam@gmail.com, matthew.brost@intel.com, 
 thomas.hellstrom@linux.intel.com, rodrigo.vivi@intel.com, 
 daniele.ceraolospurio@intel.com, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, regressions@lists.linux.dev
Content-Type: multipart/alternative; boundary="000000000000cec4810662eba6fa"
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000cec4810662eba6fa
Content-Type: text/plain; charset="UTF-8"

Hi Navon,

Tested your patch "[PATCH] drm/xe: Map Wa_22016122933 buffers WC on the
CPU side"
(
https://www.google.com/url?q=https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/&source=gmail&ust=1797700514756000&sa=E
)
on ARL-H 8086:7d51, GuC 70.83.0, applied on vanilla v7.3.9.

s2idle resume, xe pci_pm_resume (pm_print_times), 3 resumes each:

v7.3.7, workaround only (UC): 2420, 2425, 2432 ms
v7.3.9 + this patch (WC): 322, 323, 328 ms

That matches v7.3 without the workaround (311-314 ms), measured for the
regression report:
https://www.google.com/url?q=https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921&source=gmail&ust=1797700514756000&sa=E

xe probe, "GT0: Using GuC firmware" to "Initialized xe":

7.3.9 (CachyOS), without this patch (UC): 3.75 s
v7.3.9 + this patch (WC): 1.45 s

Tested-by: Vlad <kromerx@gmail.com>

Maintainers: this fixes the regression tracked by regzbot for
d5b0bf3f37f1, which is in 7.3.y since v7.3.4. Could someone trigger the
Intel CI retest on Patchwork series 175580 and pick it up for
drm-xe-fixes and stable?

#regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side

Thanks,
Vlad

On Mon, Dec 07, 2026 12:19 PM, Navon John Lukose <navonjohnlukose@gmail.com>
wrote:

> Hi Vlad,
>
> That variant is already posted as a follow-up to d5b0bf3f37f1:
>
> https://lore.kernel.org/all/20261003222145.67240-1-navonjohn
> lukose@gmail.com/
>
> It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,
> so the CPU mapping is write-combined while the GGTT side stays uncached.
> On Tales's 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he
> gave it his Reviewed-by and Tested-by. No maintainer has replied yet and
> Intel CI has not run on it.
>
> It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back
> to ~0.3 s, a Tested-by on that thread would help.
>
> #regzbot monitor: https://lore.kernel.org/all/20
> 261003222145.67240-1-navonjohnlukose@gmail.com/
> #regzbot
> <https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/#regzbot>
> fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side
>
> Thanks,
> Navon
>

--000000000000cec4810662eba6fa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi Navon,<br><br>Tested your patch &quot;[PAT=
CH] drm/xe: Map Wa_22016122933 buffers WC on the<br>CPU side&quot;<br>(<a h=
ref=3D"https://www.google.com/url?q=3Dhttps://lore.kernel.org/all/202610032=
22145.67240-1-navonjohnlukose@gmail.com/&amp;source=3Dgmail&amp;ust=3D17977=
00514756000&amp;sa=3DE">https://www.google.com/url?q=3Dhttps://lore.kernel.=
org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/&amp;source=3Dgmai=
l&amp;ust=3D1797700514756000&amp;sa=3DE</a>)<br>on ARL-H 8086:7d51, GuC 70.=
83.0, applied on vanilla v7.3.9.<br><br>s2idle resume, xe pci_pm_resume (pm=
_print_times), 3 resumes each:<br><br>  v7.3.7, workaround only (UC):   242=
0, 2425, 2432 ms<br>  v7.3.9 + this patch (WC):        322,  323,  328 ms<b=
r><br>That matches v7.3 without the workaround (311-314 ms), measured for t=
he<br>regression report:<br><a href=3D"https://www.google.com/url?q=3Dhttps=
://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921&amp;source=3Dgmai=
l&amp;ust=3D1797700514756000&amp;sa=3DE">https://www.google.com/url?q=3Dhtt=
ps://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921&amp;source=3Dgm=
ail&amp;ust=3D1797700514756000&amp;sa=3DE</a><br><br>xe probe, &quot;GT0: U=
sing GuC firmware&quot; to &quot;Initialized xe&quot;:<br><br>  7.3.9 (Cach=
yOS), without this patch (UC):  3.75 s<br>  v7.3.9 + this patch (WC):      =
            1.45 s<br><br>Tested-by: Vlad &lt;<a href=3D"mailto:kromerx@gma=
il.com">kromerx@gmail.com</a>&gt;<br><br>Maintainers: this fixes the regres=
sion tracked by regzbot for<br>d5b0bf3f37f1, which is in 7.3.y since v7.3.4=
. Could someone trigger the<br>Intel CI retest on Patchwork series 175580 a=
nd pick it up for<br>drm-xe-fixes and stable?<br><br>#regzbot fix: drm/xe: =
Map Wa_22016122933 buffers WC on the CPU side<br><br>Thanks,<br>Vlad</div><=
/body></html><br><div class=3D"gmail_extra"><div>On Mon, Dec 07, 2026 12:19=
 PM, Navon John Lukose &lt;<a href=3D"mailto:navonjohnlukose@gmail.com">nav=
onjohnlukose@gmail.com</a>&gt; wrote:<br><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi =
Vlad,<br>
<br>
That variant is already posted as a follow-up to d5b0bf3f37f1:<br>
<br>
<a href=3D"https://lore.kernel.org/all/20261003222145.67240-1-navonjohnluko=
se@gmail.com/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org=
/all/20<wbr>261003222145.67240-1-navonjohn<wbr>lukose@gmail.com/</a><br>
<br>
It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,<br=
>
so the CPU mapping is write-combined while the GGTT side stays uncached.<br=
>
On Tales&#39;s 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he<=
br>
gave it his Reviewed-by and Tested-by. No maintainer has replied yet and<br=
>
Intel CI has not run on it.<br>
<br>
It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back<br=
>
to ~0.3 s, a Tested-by on that thread would help.<br>
<br>
#regzbot monitor: <a href=3D"https://lore.kernel.org/all/20261003222145.672=
40-1-navonjohnlukose@gmail.com/#regzbot" rel=3D"noreferrer" target=3D"_blan=
k">https://lore.kernel.org/all/20<wbr>261003222145.67240-1-navonjohn<wbr>lu=
kose@gmail.com/<br>
#regzbot</a> fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side<br>
<br>
Thanks,<br>
Navon<br>
</blockquote></div></div>

--000000000000cec4810662eba6fa--
