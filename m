Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1760B606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 00:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L57D0nlI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EBAB10E09A;
	Tue,  1 Dec 2026 00:04:42 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C97F210E09A
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 00:04:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796083475;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=yrWYIoWIWV5FcGHxPzjR7V26JIn9gUQnNWxyDbkfNlI=;
 b=L57D0nlIJx4rnmRTgA0Mfgmmbs+YDn62XzL8S178WjGDrm1XNKVXILhxOhQQjDq9X/UxYc
 7aA9OHgvsVBROedZh6PoBvNpOT3iUgEKwyQqZbjLPEWoisy8fYd6/rBj0WvP6XTFaWUomi
 Ah8qcltXfj8Hb54ptq2orFJBWHvfm/U=
X-MC-Rep: binary re single
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-12-Rim7WepePpyQAe9qt74nBg-1; Tue, 1 Dec 2026 00:04:33 +0000
X-MC-Unique: Rim7WepePpyQAe9qt74nBg-1
X-Mimecast-MFC-AGG-ID: Rim7WepePpyQAe9qt74nBg_1796083473
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d32f54d21so211030561cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796083473; x=1796688273;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qQB08N8nhku/+LIqYU6102gZCt12LndZBamzO3OC+xs=;
 b=unhztW49qPuPrjwSCnTpzV/RcL4OFId2ECLCj5Tg8geM/05BXNJuoNlZrDKtbEu16Q
 V26nPOt9yxKW4K7WjTwUNsgLOqQp8o+7hJzzayMiY/QGjjRkPpyTKuQZWAfduAPB7hwa
 rNE7AWmDl9KuotJFTBmTbHQcYI6H/2Amf4Xi/3ygQwmdRfku6EprNG7aqCn8nuQF+Jb5
 U0wpZTUlw7PfO0FcxMYOWpM4cdG0RULaxnkodYTMqnxFQsqnr/q1UDmcfeuRk0/gN2fO
 fTX9PvNJcDJBOENF2bMhkWMIN1cn1nXU8blwSWS+EDIasS9BF9jdaS20O50oU1T/exXc
 lJBA==
X-Gm-Message-State: APuU4Z8hrpcKbHG4RAvmdKCoCFbT657TV0O9qTrJvvUPHF0w4ATFkoYA
 GjOULZ7/S61qTCczx9mByGP8CfYnnv4wI//n/8GOUvZ7j9UMXRmWWns47YGjDsxjXfid+H47+Qy
 RHPm09Rv6PnSGaQTjfx6LNHWp9YmU2oZNaoUTHLmkIwa97t/wytJgvgkJfFPFaAC46DF/OA==
X-Gm-Gg: AZFdTZeRn9M/jxiyL+YgufniPNZeEVWp4kutmC/4ClBEb5ZL3Yn4UiSriafQDtZvOvV
 LfRzlhpJzoP0+WlkbUozPRpAnxJ4M9Hh+Kk8DGfxzidzoNBHSLH/38x5NpEXjWPeGLriMAouyRO
 ZH6Kwnak/pL359gna25AQsgCwMRuNHdFdk/wfaq6RGU1mytKGJorFKAuJclQPQwKOBUVwaA/BiX
 +mt+K8shZ41vGufFKrPrHB3MMwu3FPzzSdcVXlwly5q2zT8Qkcm3kInx2O/FR5Wpt1lQv6TxLR9
 k40oQkIepdkmxw1h5VDPzMCCzGFNWKij40BtR0V8ybJgfxUn8e3BnHpwrGNFfZg2InFMZMlAYHx
 9hp/7L0aWUTrCa6TrASmwLgkbl4ao3oeLr17wWc+hKqltoOVwxwKGrHsfRRKyb+tPceB4UqHEMt
 o=
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id
 d75a77b69052e-55d76a8793fmr662219801cf.48.1796083473188; 
 Mon, 30 Nov 2026 16:04:33 -0800 (PST)
X-Received: by 2002:a05:622a:2587:b0:55d:2c25:9c77 with SMTP id
 d75a77b69052e-55d76a8793fmr662219261cf.48.1796083472658; 
 Mon, 30 Nov 2026 16:04:32 -0800 (PST)
Received: from [192.168.5.11] (pool-108-49-8-79.bstnma.east.verizon.net.
 [108.49.8.79]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d78812968sm296016381cf.9.2026.11.30.16.04.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:04:31 -0800 (PST)
Message-ID: <b428ecca73fe06438bbf676e8ef1176999308fb7.camel@redhat.com>
Subject: Re: [PATCH 1/2] drm/nouveau: Handle NVIF_CONN_TV and fix error
 cleanup in nouveau_connector_create()
From: lyude@redhat.com
To: Ian Rogers <irogers@google.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann	 <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter	 <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, Elkin Cruz
 <elkin@google.com>
Date: Mon, 30 Nov 2026 19:04:30 -0500
In-Reply-To: <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
References: <cover.1795106937.git.irogers@google.com>
 <f0db7ca640d19d1021b4031b08be426532425095.1795106937.git.irogers@google.com>
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: zOuCDYLdIyDjrM9NZ7-tLBMm1BrJYsM4ntyIOyOLKrY_1796083473
X-Mimecast-Originator: redhat.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 2026-11-19 at 09:03 -0800, Ian Rogers wrote:
> In nouveau_connector_create(), the switch translating nvif connector
> types (nv_connector->conn.info.type) to DCB connector types omits
> NVIF_CONN_TV, even though nvkm_uconn_new() maps DCB TV connectors to
> NVIF_CONN_V0_TV -> NVIF_CONN_TV and the rest of nouveau_connector.c
> handles DCB_CONNECTOR_TV_0.
>=20
> Furthermore, the default branch returns NULL without destroying
> nv_connector->conn or freeing nv_connector, whereas both callers
> (nv50_display_create() and nv04_display_create()) check only
> IS_ERR(connector) and immediately dereference connector on NULL.
>=20
> Map NVIF_CONN_TV to DCB_CONNECTOR_TV_0, and clean up nv_connector-
> >conn
> and nv_connector before returning ERR_PTR(-EINVAL) in the default
> branch.
>=20
> Found by enabling Clang's -Wswitch-enum on an x86_64 allyesconfig
> build,
> with AI coding assistant help to audit the warning and prepare the
> fix.
> Build-tested with Clang; not runtime-tested on NVIDIA GPU hardware.
>=20
> Fixes: 8b7d92cad953 ("drm/nouveau/kms/nv50-: create connectors based
> on nvkm info")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/gpu/drm/nouveau/nouveau_connector.c | 7 ++++++-
> =C2=A01 file changed, 6 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/nouveau/nouveau_connector.c
> b/drivers/gpu/drm/nouveau/nouveau_connector.c
> index cc3caf8de64b..51580824df36 100644
> --- a/drivers/gpu/drm/nouveau/nouveau_connector.c
> +++ b/drivers/gpu/drm/nouveau/nouveau_connector.c
> @@ -1394,6 +1394,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0
> =C2=A0=09=09switch (nv_connector->conn.info.type) {
> =C2=A0=09=09case NVIF_CONN_VGA=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D D=
CB_CONNECTOR_VGA;
> break;
> +=09=09case NVIF_CONN_TV:
> +=09=09=09type =3D DCB_CONNECTOR_TV_0;
> +=09=09=09break;

Make sure that the formatting of patches that you send matches the
formatting of the lines around it

Also, this should be split into two patches.

> =C2=A0=09=09case NVIF_CONN_DVI_I=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_I; break;
> =C2=A0=09=09case NVIF_CONN_DVI_D=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_DVI_D; break;
> =C2=A0=09=09case NVIF_CONN_LVDS=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D DCB_CO=
NNECTOR_LVDS;
> break;
> @@ -1403,7 +1406,9 @@ nouveau_connector_create(struct drm_device
> *dev, int index)
> =C2=A0=09=09case NVIF_CONN_HDMI=C2=A0=C2=A0=C2=A0=C2=A0 : type =3D
> DCB_CONNECTOR_HDMI_0; break;
> =C2=A0=09=09default:
> =C2=A0=09=09=09WARN_ON(1);
> -=09=09=09return NULL;
> +=09=09=09nvif_conn_dtor(&nv_connector->conn);
> +=09=09=09kfree(nv_connector);
> +=09=09=09return ERR_PTR(-EINVAL);
> =C2=A0=09=09}
> =C2=A0
> =C2=A0=09=09nv_connector->type =3D type;
