Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6FF606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=tuta.io header.i=@tuta.io header.a=rsa-sha256 header.s=s1 header.b=En8PQ6H0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CC4E410FBC1;
	Tue,  8 Dec 2026 15:43:34 +0000 (UTC)
Received: from mail.w13.tutanota.de (mail.w13.tutanota.de [185.205.69.213])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 380C210E4A5
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:01:41 +0000 (UTC)
Received: from tutadb.w10.tutanota.de (w10.api.tuta.com [IPv6:fd:ac::d:10])
 by mail.w13.tutanota.de (Postfix) with ESMTP id B10081B3DD09D
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 16:52:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1796572371; 
 s=s1; d=tuta.io;
 h=From:From:To:To:Subject:Subject:Content-Description:Content-ID:Content-Type:Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:In-Reply-To:In-Reply-To:MIME-Version:MIME-Version:Message-ID:Message-ID:Reply-To:References:References:Sender:Feedback-ID;
 bh=8eEH9Xa+jub5Pcd1WAX04mSM0TiVzIWsqiihJ3lqJkM=;
 b=En8PQ6H03MvH6njvBugkgADVAvXYT8FISZQq6hzUqUhZhGeR/ZCvJ34HXIX8iyap
 ikT8+9Rj3gtoKNsB+YiVkE5/l2Q2fQJpyNSZ5VlHoI70DtitRtIbirComVNrfrwD6Ul
 +L/Xc9IyCALgkGwURVLdWdcYhMlqkxy9qy7tBgTE4oLlt06uiyoTJrs2J4Nkg+ZoA/e
 EcOHGIpSJrbRgjfGXxi9BHnurcgCcknLGMvuqdwXGFnrFICehUeSXU83C1ezRyNid9E
 1F1Zx5Rxh7nyA3a/kH9RYuWNHxs+VXq4FUxdNZ1C4h9zkAcU3To4ohbDgBDuxIqDv0H
 fZipbikGGQ==
Date: Sun, 6 Dec 2026 16:52:51 +0100 (CET)
From: jakub_ludera@tuta.io
To: Sashiko Reviews <sashiko-reviews@lists.linux.dev>
Cc: Dri Devel <dri-devel@lists.freedesktop.org>
Message-ID: <P8B2dwL--7-9@tuta.io>
In-Reply-To: <sashiko-outbox-252496@kernel.org>
References: <20261206-fix-gp100-hwmon-pwm-v2-0-701cd99b3585@tuta.io>
 <20261206-fix-gp100-hwmon-pwm-v2-1-701cd99b3585@tuta.io>
 <sashiko-outbox-252496@kernel.org>
Subject: Re: [PATCH v2 1/3] drm/nouveau/therm: guard fanboost against PMU
 control and split gv100_therm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_158136_1876164246.1796572371719"
Feedback-ID: 018c141f50a8b3397113e834a0906b94deaa2c94198f99b0cab13b25f735f5f2cfd390f3e14aa858f30071a891fe6b0d33c13e573f746ad8a177df8974fe63400d:01a2e5ce129657b251f8e4c48ea3ec6443195d22117617d53e385b3c416c452a1e53442ff7f54ebe4c777ccfbd433367af:tutamail
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_Part_158136_1876164246.1796572371719
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


I notice there is some more hits from the Sashiko bot, i will no longer be =
dedicating today's time to these patches as a new RCE reportedly surfaced f=
or Valve's Source 1 that i would like to investigate.=C2=A0
Dec 6, 2026, 15:57 by sashiko-bot@kernel.org:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/nouveau/therm: gv100_therm_new() placed in gp100.c with dead
>  GSP check
> --
>
> commit 90f846cf1c9f849ce9e538a349a6d11abce936b8
> Author: Jakub Ludera <jakub_ludera@tuta.io>
>
> drm/nouveau/therm: guard fanboost against PMU control and split gv100_the=
rm
>
> This commit skips fanboost fan speed updates when PMU firmware controls t=
he
> fan, and splits out gv100_therm_new() for Volta and Turing chipsets.
>
>> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c b/drivers=
/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
>> index 5392833d36148..25de5889119e7 100644
>> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
>> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c
>> @@ -50,6 +50,22 @@ gp100_therm =3D {
>>  .program_alarms =3D nvkm_therm_program_alarms_polling,
>>  };
>> =20
>> +static const struct nvkm_therm_func
>> +gv100_therm =3D {
>> +=09.temp_get =3D gp100_temp_get,
>> +=09.program_alarms =3D nvkm_therm_program_alarms_polling,
>> +};
>> +
>> +int
>> +gv100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type,=
 int inst,
>> +=09=09struct nvkm_therm **ptherm)
>> +{
>> +=09if (nvkm_gsp_rm(device->gsp))
>> +=09=09return -ENODEV;
>> +
>> +=09return nvkm_therm_new_(&gv100_therm, device, type, inst, ptherm);
>> +}
>> +
>>  int
>>  gp100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type,=
 int inst,
>>  struct nvkm_therm **ptherm)
>>
>
> [Severity: Low]
> Should gv100_therm and gv100_therm_new() live in a dedicated gv100.c file
> instead of gp100.c?
>
> Across NVKM, chipset constructors live in their own matching files, and
> keeping gv100_therm here couples future Volta and Turing work to gp100.c.
> Exporting gp100_temp_get() in priv.h and placing gv100_therm_new() in
> gv100.c would match the rest of nvkm/subdev/therm/.
>
> Also, now that Volta and Turing use gv100_therm_new(), only Pascal chipse=
ts
> (GP100-GP108) call gp100_therm_new().  None of those instantiate a GSP su=
bdev,
> so the nvkm_gsp_rm(device->gsp) check remaining in gp100_therm_new() is n=
ow
> dead code and can be removed.
>
> --=20
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-gp10=
0-hwmon-pwm-v2-0-701cd99b3585@tuta.io?part=3D1
>


------=_Part_158136_1876164246.1796572371719
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DUTF-8=
">
  </head>
  <body>
<div dir=3D"auto"><br></div><div dir=3D"auto">I notice there is some more h=
its from the Sashiko bot, i will no longer be dedicating today's time to th=
ese patches as a new RCE reportedly surfaced for Valve's Source 1 that i wo=
uld like to investigate.&nbsp;</div><div dir=3D"auto"><br></div><div data-t=
uta-quote-info-line=3D"true">Dec 6, 2026, 15:57 by sashiko-bot@kernel.org:<=
br></div><blockquote class=3D"tutanota_quote" style=3D"border-left: 1px sol=
id #93A3B8; padding-left: 10px; margin-left: 5px;"><div dir=3D"auto">Thank =
you for your contribution! Sashiko AI review found 1 potential<br></div><di=
v dir=3D"auto">issue to consider:<br></div><div dir=3D"auto">- [Low] drm/no=
uveau/therm: gv100_therm_new() placed in gp100.c with dead<br></div><div di=
r=3D"auto"> GSP check<br></div><div dir=3D"auto">--<br></div><div dir=3D"au=
to"><br></div><div dir=3D"auto">commit 90f846cf1c9f849ce9e538a349a6d11abce9=
36b8<br></div><div dir=3D"auto">Author: Jakub Ludera &lt;jakub_ludera@tuta.=
io&gt;<br></div><div dir=3D"auto"><br></div><div dir=3D"auto">drm/nouveau/t=
herm: guard fanboost against PMU control and split gv100_therm<br></div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">This commit skips fanboost fan s=
peed updates when PMU firmware controls the<br></div><div dir=3D"auto">fan,=
 and splits out gv100_therm_new() for Volta and Turing chipsets.<br></div><=
blockquote><div dir=3D"auto">diff --git a/drivers/gpu/drm/nouveau/nvkm/subd=
ev/therm/gp100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c<br></d=
iv><div dir=3D"auto">index 5392833d36148..25de5889119e7 100644<br></div><di=
v dir=3D"auto">--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp100.c<br><=
/div><div dir=3D"auto">+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gp10=
0.c<br></div><div dir=3D"auto">@@ -50,6 +50,22 @@ gp100_therm =3D {<br></di=
v><div dir=3D"auto"> .program_alarms =3D nvkm_therm_program_alarms_polling,=
<br></div><div dir=3D"auto"> };<br></div><div dir=3D"auto"> <br></div><div =
dir=3D"auto">+static const struct nvkm_therm_func<br></div><div dir=3D"auto=
">+gv100_therm =3D {<br></div><div dir=3D"auto">+=09.temp_get =3D gp100_tem=
p_get,<br></div><div dir=3D"auto">+=09.program_alarms =3D nvkm_therm_progra=
m_alarms_polling,<br></div><div dir=3D"auto">+};<br></div><div dir=3D"auto"=
>+<br></div><div dir=3D"auto">+int<br></div><div dir=3D"auto">+gv100_therm_=
new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,<br></=
div><div dir=3D"auto">+=09=09struct nvkm_therm **ptherm)<br></div><div dir=
=3D"auto">+{<br></div><div dir=3D"auto">+=09if (nvkm_gsp_rm(device-&gt;gsp)=
)<br></div><div dir=3D"auto">+=09=09return -ENODEV;<br></div><div dir=3D"au=
to">+<br></div><div dir=3D"auto">+=09return nvkm_therm_new_(&amp;gv100_ther=
m, device, type, inst, ptherm);<br></div><div dir=3D"auto">+}<br></div><div=
 dir=3D"auto">+<br></div><div dir=3D"auto"> int<br></div><div dir=3D"auto">=
 gp100_therm_new(struct nvkm_device *device, enum nvkm_subdev_type type, in=
t inst,<br></div><div dir=3D"auto"> struct nvkm_therm **ptherm)<br></div></=
blockquote><div dir=3D"auto"><br></div><div dir=3D"auto">[Severity: Low]<br=
></div><div dir=3D"auto">Should gv100_therm and gv100_therm_new() live in a=
 dedicated gv100.c file<br></div><div dir=3D"auto">instead of gp100.c?<br><=
/div><div dir=3D"auto"><br></div><div dir=3D"auto">Across NVKM, chipset con=
structors live in their own matching files, and<br></div><div dir=3D"auto">=
keeping gv100_therm here couples future Volta and Turing work to gp100.c.<b=
r></div><div dir=3D"auto">Exporting gp100_temp_get() in priv.h and placing =
gv100_therm_new() in<br></div><div dir=3D"auto">gv100.c would match the res=
t of nvkm/subdev/therm/.<br></div><div dir=3D"auto"><br></div><div dir=3D"a=
uto">Also, now that Volta and Turing use gv100_therm_new(), only Pascal chi=
psets<br></div><div dir=3D"auto">(GP100-GP108) call gp100_therm_new().  Non=
e of those instantiate a GSP subdev,<br></div><div dir=3D"auto">so the nvkm=
_gsp_rm(device-&gt;gsp) check remaining in gp100_therm_new() is now<br></di=
v><div dir=3D"auto">dead code and can be removed.<br></div><div dir=3D"auto=
"><br></div><div dir=3D"auto">-- <br></div><div dir=3D"auto">Sashiko AI rev=
iew =C2=B7 https://sashiko.dev/#/patchset/20261206-fix-gp100-hwmon-pwm-v2-0=
-701cd99b3585@tuta.io?part=3D1<br></div></blockquote><div dir=3D"auto"><br>=
</div>  </body>
</html>

------=_Part_158136_1876164246.1796572371719--
