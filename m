Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FA89606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 16:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CeTYCTxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D678C112F24;
	Fri,  4 Dec 2026 16:35:23 +0000 (UTC)
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com
 [209.85.222.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 58503113076
 for <dri-devel@lists.freedesktop.org>; Fri,  4 Dec 2026 16:35:17 +0000 (UTC)
Received: by mail-ua1-f48.google.com with SMTP id
 a1e0cc1a2514c-99e0db26c4bso281471241.2
 for <dri-devel@lists.freedesktop.org>; Fri, 04 Dec 2026 08:35:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796402116; cv=none;
 d=google.com; s=arc-20260327;
 b=ioFk9drP66ecpdMcH2F5ELoqAmJop11G3O7b3l3MaJs9ZdvRRh3VPQblboZj/wgoWs
 zUzO8mS9I50cXr69y4hwQcNnt4TGV1+MMTj7BL2hWX+hh7sVcyqjhQaEp9OEZPyjSPmp
 PkKbAAhj56dZVQHYu6QDdCTU3hxrLombXzKY5Jeg071QL0pHi9aywTCCrhkKWanmtjZ9
 T1l0Xycg9qyTDCFKObcfghaPfgR/YHye76XuYEtgO635CUM9gDAkd3Ph2WRoEWlja/dg
 klwF8BW33/L7w9q84EU06lioW7j0iQBiPqAngVGgh7YTpIk+9/7Uwd51YkDTQYJmPhbC
 IYtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
 fh=jVkNRt11iVDX971ngSAIJEUViELTKfuNu0gFf3JrC9U=;
 b=EN7RsivzwwsQT7E6JZY/ww/qKiEPI4+JEBTZOB4g9KofHwza48WMnZ5RUnZeXoRSAf
 IonatqhkNWXU+Ng0SJw3NM1+ymeVOxSlXLIMULNmJW3dpI3d1mOPXeF3RQcWgBgouHfe
 znrcBDw5lsITqz1r7zGTfQYA4qF8WDLZ2MoVwxyCo2uYfm1SI84jBQD5T1eDx3Z1YaWM
 ZrN1pXFEtkiUn1qiBpvMcKiem+MeAOhGzRTfTB3qPb/ofW/7d5/WCtWuekfEVV740OOR
 1M7LKc7iBVwcGWIGgK+rIMELJ7EqVJcGvub5GCa8oCLeBN1eJ51ZgX2P5E1dnNZRY/2h
 uQbQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1796402116; x=1797006916;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
 b=CeTYCTxvAl6Ntok2KmYZJU+0cEPJLSuXPgh85k/9EB4uA96c0wfMpJp9KvtWf7r/QS
 9zaPEmwcKg6O87EbYtioxhGv02E79NsYQsyGQ4yHunzslQ9HRPrYT5aw2ULVxNmZ3gd4
 BFSeoznioI9ZSidI91mEcv4RudwW1zv+0mI/Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796402116; x=1797006916;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fZjBizBVN7LedLDbpGNiYIw22RKFerPmaATLCEX4/Xg=;
 b=ClMkk60gDRRxs1ZdZ4fC+/czJL9gbbQNFg0tJL3civf3Wom7tyAMpZzzy4ucC/sOIg
 F8l1gWJArJcIk/zfa1Zh10U7kOF7p9/dh/DN9qcwgC1s4/yfwjl8mrwyJdr4T2+CNd9o
 /sYslYbPWEqEN5Eb6Z1fXxCZJ+A9UJIMn4h6neQILdCHydmxlr1H0oVAwigwb2k3VfNn
 VC5FvGPvJ9Pef4wPzcrFdal/ZLXc68h6Yo4CkSe1eVZdpgJWU893jOAauU5AtnEqmRmu
 Z7WJwXdd2Z/70qkM7AW/i4J+sMmXuq8EA6tcwYRyg4dIzDo3sWRFZ62AmeTupXQnjW3T
 NL9g==
X-Forwarded-Encrypted: i=1;
 AL+hErEFLksRy7pwLFIdXvkdpBO/4wDBL4a0E5iW+2uV4C1qgh8VMFdIdzne7G3jko2XdovOwatYKsdyw7k=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9Pr7G7NIHy8hTZJr33SZJBarQl3zPqo1ntxdWObV0pyvCkybLQ
 UrBukDrYjDrxzhx/D30rZegIqD99xZUKIYhkzSYb/Lwvg5BnPIh0ATaKy3/963baytSgFgJkPfx
 83tHMhTHPSvWGfbIDSbzjBtdZ7MvfH76D0g1YpDg9YA==
X-Gm-Gg: AZFdTZeru7xUY5Fhjxf8vdyrCd786VcN3k+8xD9jKAe2urEoyVyWYdwRbqlwzTceFry
 nK/ciwZlWkBtEc/Hl2+s6un8mmjs6KF/5VWCrDHHzb2M9RK0gkrzJkU/d2mCVbJGi3Xu9IeIYfU
 Nh9PipIWNK+Uy0LbMXPvDsD0MQRTHvoCyN7ESbZKyAbNcTP79A7lWyXPcekXdLKSLkC+bhlmm10
 jYJsfeqg0yqIHv+Vk6zjg7ua8VQT1bVhRid4AVYn0EaUL6vB/4ixLPQVzmgpG28FNZ/ByV7IVbO
 ixJ9XDMozvjWJcX0BdatoZKwmK/zkpR33l7VYLXEdSemAPpnUIjl1FSRJTRKFBDn2dBg1825Lbm
 0G4joUcNavZ0gGrFe8d3EIqUhOlDozUUx8jet+eoU2As4iMD5IRbpzIRXSCdYLWPebg==
X-Received: by 2002:a05:6102:148c:b0:7d0:b125:79c3 with SMTP id
 ada2fe7eead31-7daec85c4b9mr2025903137.26.1796402115672; Fri, 04 Dec 2026
 08:35:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261028131823.2649142-1-dario.binacchi@amarulasolutions.com>
 <5dd92812-f44c-47aa-a8e5-94b0c1fd018a@foss.st.com>
 <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
In-Reply-To: <943381b1-d8b7-4eed-befc-a4b93fcd3622@foss.st.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:35:04 +0100
X-Gm-Features: Aa3M54ohNaIbVBKuUPMcblhS4wBV73RXTwHFS2lyt9IK_9O1wy_lvRPQtWp-tFw
Message-ID: <CABGWkvqebXYEitkmC62Lz+=u2fsbnaPitwHctv27eS0ZoxURow@mail.gmail.com>
Subject: Re: [PATCH] drm/stm: ltdc: create blend mode property
To: Yannick FERTRE <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>
Cc: Philippe Cornu <philippe.cornu@foss.st.com>, michael@amarulasolutions.com, 
 linux-amarula@amarulasolutions.com, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 Daniel Stone <daniels@collabora.com>, David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, Maxime Ripard <mripard@kernel.org>,
 Pekka Paalanen <pekka.paalanen@collabora.com>, Simona Vetter <simona@ffwll.ch>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-stm32@st-md-mailman.stormreply.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rapha=C3=ABl,

On Tue, Dec 1, 2026 at 10:07=E2=80=AFAM Yannick FERTRE
<yannick.fertre@foss.st.com> wrote:
>
> Hi Dario,
>
> thanks for this patch.
>
> Acked-by: Yannick Fertre <yannick.fertre@foss.st.com>
> Tested-by: Yannick Fertre <yannick.fertre@foss.st.com>

Thanks Yannick.

Could this go through drm-misc-fixes? The warning is there since v7.3.

Thanks and regards,
Dario

>
> Best regards
>
> On 11/20/26 12:27, Raphael Gallais-Pou wrote:
> > On 10/28/26 14:18, Dario Binacchi wrote:
> >> After commit 860e748bddcc ("drm: ensure blend mode supported if pixel
> >> format with alpha exposed") we get warnings at boot:
> >>
> >> stm32-display 48010000.display-controller: [drm] [PLANE:37:plane-0] pi=
xel format with alpha exposed but blend mode not setup. Please fix.
> >>
> >> The LTDC blends the pixel formats with alpha by straight alpha, the
> >> only mode implemented in the driver. Create the blend mode property
> >> with DRM_MODE_BLEND_COVERAGE only.
> >>
> >> Fixes: 860e748bddcc ("drm: ensure blend mode supported if pixel format=
 with alpha exposed")
> >> Signed-off-by: Dario Binacchi<dario.binacchi@amarulasolutions.com>
> >>
> >> ---
> >>
> > Hi Dario,
> >
> > Reviewed-by: Rapha=C3=ABl Gallais-Pou<raphael.gallais-pou@foss.st.com>
> >
> > Best regards,
> > Rapha=C3=ABl



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
