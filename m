Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C84FD606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:45:30 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEC5910FC1C;
	Tue,  8 Dec 2026 15:44:12 +0000 (UTC)
X-Greylist: delayed 901 seconds by postgrey-1.36 at gabe;
 Mon, 07 Dec 2026 12:45:35 UTC
Received: from sender5-of-o52.zoho.com (sender5-of-o52.zoho.com
 [165.173.182.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1248010F31D
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 12:45:35 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; t=1796646616; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=XtffxnyaHwv+PmQyWAQhy1C+ysMKzaHgXdp3qEiI6Ss3gRrW76ZJaHXV+Y5D9i8xE3lwiJTyUibVKED5Nazc6iVX3Z2xpx63c2FQn3Ddf7r7Wq6M26viFf9p3zcH6q0rKcPXR2+MDkIJKiEHrWavD8KW41OKbGEhgk7AQfJCF3Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1796646616;
 h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=NpiFC+OMzNl2goyYQVA/oxm4Rg6kOnl7a0TRJOVdhvA=; 
 b=nOuWLxooQPmY70CPPUiyBLrbyOifPefqXQ3H4xSLNLZ/IeIewBV0XbrnkmCDfMOc8KgTSlrYPobEp+c1+KyqZgXZ9B8404hsoMKakK1E3c01XO8nNWxHD4ZkV1bEYWNhw0QfSA7K+G520u9h3Vm8+NKSBf4unTfDNQJh9HD9wO0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 spf=pass  smtp.mailfrom=thesnowfield@sakurapi.org;
 dmarc=pass header.from=<thesnowfield@sakurapi.org>
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1796646614806969.2584107436019;
 Mon, 7 Dec 2026 04:30:14 -0800 (PST)
Date: Mon, 07 Dec 2026 20:30:14 +0800
From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
To: "Chaoyi Chen" <chaoyi.chen@rock-chips.com>
Cc: "Sandy Huang" <hjc@rock-chips.com>, "Heiko Stuebner" <heiko@sntech.de>,
 "Andy Yan" <andyshrk@163.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>,
 "Damon Ding" <damon.ding@rock-chips.com>,
 "Yuanpai Zhang" <ssp97@sakurapi.org>,
 "dri-devel" <dri-devel@lists.freedesktop.org>,
 "devicetree" <devicetree@vger.kernel.org>,
 "linux-rockchip" <linux-rockchip@lists.infradead.org>,
 "linux-arm-kernel" <linux-arm-kernel@lists.infradead.org>,
 "linux-kernel" <linux-kernel@vger.kernel.org>
Message-Id: <1a2507bb702.3a135514225772.463722206003983561@sakurapi.org>
In-Reply-To: <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
References: <20261206-b4-rk3308-vop-v1-0-f686c327e0e7@sakurapi.org>
 <20261206-b4-rk3308-vop-v1-2-f686c327e0e7@sakurapi.org>
 <a37e8663-da4f-46f3-83d7-7845bb13a9ec@rock-chips.com>
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
 boundary="----=_Part_378088_2076769296.1796646614786"
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

------=_Part_378088_2076769296.1796646614786
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chaoyi,



Thanks for the review.



1280x800 is came from the VOP chapter in the RK3308 TRM-Part2 (Revision 1.1=
, Aug. 2018),

although other sections of the datasheet/TRM mention 1080p.



Since there seems to be an inconsistency in the documentation,

could you confirm whether the RK3308 VOP hardware actually supports up to 1=
920x1080?



If 1920x1080 is the actual the limit, I will update to 1920x1080 in v2.



Best regards,

Chiyuki







From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
To: <thesnowfield@sakurapi.org>
Cc: "Sandy Huang"<hjc@rock-chips.com>, "Heiko Stuebner"<heiko@sntech.de>, "=
Andy Yan"<andyshrk@163.com>, "Rob Herring"<robh@kernel.org>, "Krzysztof Koz=
lowski"<krzk+dt@kernel.org>, "Conor Dooley"<conor+dt@kernel.org>, "Damon Di=
ng"<damon.ding@rock-chips.com>, "Yuanpai Zhang"<ssp97@sakurapi.org>, <dri-d=
evel@lists.freedesktop.org>, <devicetree@vger.kernel.org>, <linux-rockchip@=
lists.infradead.org>, <linux-arm-kernel@lists.infradead.org>, <linux-kernel=
@vger.kernel.org>
Date: Mon, 07 Dec 2026 10:12:05 +0800
Subject: Re: [PATCH 2/3] drm/rockchip: vop: Add support for RK3308



Hi,=20
=20
On 12/6/2026 7:17 PM, Chiyuki Akatsuki via B4 Relay wrote:=20
> From: Chiyuki Akatsuki < mailto:thesnowfield@sakurapi.org >=20
>=20
> Add VOP support for the Rockchip RK3308 SoC:=20
> - Internal RGB LCDC output interface.=20
> - WIN0 (primary, with scaling) and WIN1 (cursor) planes.=20
> - Max output resolution of 1280x800.=20
=20
Why? I think the maximum resolution should be 1920x1080.=20
=20
>=20
> Co-developed-by: Yuanpai Zhang < mailto:ssp97@sakurapi.org >=20
> Signed-off-by: Yuanpai Zhang < mailto:ssp97@sakurapi.org >=20
> Signed-off-by: Chiyuki Akatsuki < mailto:thesnowfield@sakurapi.org >=20
> ---=20
>  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++=
++++++=20
>  1 file changed, 40 insertions(+)=20
>=20
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/dr=
m/rockchip/rockchip_vop_reg.c=20
> index 72301e0a3..ebafdae4d 100644=20
> --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c=20
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c=20
> @@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop =3D {=20
>  =C2=A0=C2=A0=C2=A0=C2=A0.max_output =3D { 1280, 1280 },=20
>  };=20
>=20
> +static const struct vop_output rk3308_output =3D {=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.rgb_en =3D VOP_REG(PX30_DSP_CTRL0, 0x1, 0),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.rgb_dclk_pol =3D VOP_REG(PX30_DSP_CTRL0, 0x1, 1=
),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.rgb_pin_pol =3D VOP_REG(PX30_DSP_CTRL0, 0x7, 2)=
,=20
> +};=20
> +=20
> +static const struct vop_common rk3308_common =3D {=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.standby =3D VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1=
),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.cfg_done =3D VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x=
1, 0),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.dsp_blank =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 14),=
=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.dither_down_en =3D VOP_REG(PX30_DSP_CTRL2, 0x1,=
 8),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.dither_down_sel =3D VOP_REG(PX30_DSP_CTRL2, 0x1=
, 7),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.dither_down_mode =3D VOP_REG(PX30_DSP_CTRL2, 0x=
1, 6),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.dither_up =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 2),=
=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.dsp_lut_en =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 5),=
=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.gate_en =3D VOP_REG(PX30_SYS_CTRL2, 0x1, 0),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.out_mode =3D VOP_REG(PX30_DSP_CTRL2, 0xf, 16),=
=20
> +};=20
> +=20
> +static const struct vop_win_data rk3308_vop_win_data[] =3D {=20
> +=C2=A0=C2=A0=C2=A0=C2=A0{ .base =3D 0x00, .phy =3D &px30_win0_data,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0  .type =3D DRM_PLANE_TYPE_PRIMARY },=20
> +=C2=A0=C2=A0=C2=A0=C2=A0{ .base =3D 0x00, .phy =3D &px30_win1_data,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0  .type =3D DRM_PLANE_TYPE_CURSOR },=20
> +};=20
> +=20
> +static const struct vop_data rk3308_vop =3D {=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.version =3D VOP_VERSION(2, 7),=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.feature =3D VOP_FEATURE_INTERNAL_RGB,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.intr =3D &px30_intr,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.common =3D &rk3308_common,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.modeset =3D &px30_modeset,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.output =3D &rk3308_output,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.win =3D rk3308_vop_win_data,=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.win_size =3D ARRAY_SIZE(rk3308_vop_win_data),=
=20
> +=C2=A0=C2=A0=C2=A0=C2=A0.max_output =3D { 1280, 800 },=20
> +};=20
> +=20
>  static const struct vop_common rv1126_common =3D {=20
>  =C2=A0=C2=A0=C2=A0=C2=A0.standby =3D VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1=
),=20
>  =C2=A0=C2=A0=C2=A0=C2=A0.out_mode =3D VOP_REG(PX30_DSP_CTRL2, 0xf, 16),=
=20
> @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_matc=
h[] =3D {=20
>  =C2=A0=C2=A0=C2=A0=C2=A0  .data =3D &rk3188_vop },=20
>  =C2=A0=C2=A0=C2=A0=C2=A0{ .compatible =3D "rockchip,rk3288-vop",=20
>  =C2=A0=C2=A0=C2=A0=C2=A0  .data =3D &rk3288_vop },=20
> +=C2=A0=C2=A0=C2=A0=C2=A0{ .compatible =3D "rockchip,rk3308-vop",=20
> +=C2=A0=C2=A0=C2=A0=C2=A0  .data =3D &rk3308_vop },=20
>  =C2=A0=C2=A0=C2=A0=C2=A0{ .compatible =3D "rockchip,rk3368-vop",=20
>  =C2=A0=C2=A0=C2=A0=C2=A0  .data =3D &rk3368_vop },=20
>  =C2=A0=C2=A0=C2=A0=C2=A0{ .compatible =3D "rockchip,rk3366-vop",=20
>=20
=20
--=20
Best,=20
Chaoyi
------=_Part_378088_2076769296.1796646614786
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"><html><head>=
<meta content=3D"text/html;charset=3DUTF-8" http-equiv=3D"Content-Type"></h=
ead><body ><div style=3D"font-family: Verdana, Arial, Helvetica, sans-serif=
; font-size: 10pt;"><div>Hi Chaoyi,<br></div><div><br></div><div>Thanks for=
 the review.<br></div><div><br></div><div>1280x800 is came from the VOP cha=
pter in the RK3308 TRM-Part2 (Revision 1.1, Aug. 2018),<br></div><div>altho=
ugh other sections of the datasheet/TRM mention 1080p.<br></div><div><br></=
div><div>Since there seems to be an inconsistency in the documentation,<br>=
</div><div>could you confirm whether the RK3308 VOP hardware actually suppo=
rts up to 1920x1080?<br></div><div><br></div><div>If 1920x1080 is the actua=
l the limit, I will update to 1920x1080 in v2.<br></div><div><br></div><div=
>Best regards,<br></div><div>Chiyuki<br></div><div><br></div><div class=3D"=
zmail_extra_hr" style=3D"border-top: 1px solid rgb(204, 204, 204); height: =
0px; margin-top: 10px; margin-bottom: 10px; line-height: 0px;"><br></div><d=
iv class=3D"zmail_extra" data-zbluepencil-ignore=3D"true"><div><br></div><d=
iv id=3D"Zm-_Id_-Sgn1">From: Chaoyi Chen &lt;chaoyi.chen@rock-chips.com&gt;=
<br>To: &lt;thesnowfield@sakurapi.org&gt;<br>Cc: "Sandy Huang"&lt;hjc@rock-=
chips.com&gt;, "Heiko Stuebner"&lt;heiko@sntech.de&gt;, "Andy Yan"&lt;andys=
hrk@163.com&gt;, "Rob Herring"&lt;robh@kernel.org&gt;, "Krzysztof Kozlowski=
"&lt;krzk+dt@kernel.org&gt;, "Conor Dooley"&lt;conor+dt@kernel.org&gt;, "Da=
mon Ding"&lt;damon.ding@rock-chips.com&gt;, "Yuanpai Zhang"&lt;ssp97@sakura=
pi.org&gt;, &lt;dri-devel@lists.freedesktop.org&gt;, &lt;devicetree@vger.ke=
rnel.org&gt;, &lt;linux-rockchip@lists.infradead.org&gt;, &lt;linux-arm-ker=
nel@lists.infradead.org&gt;, &lt;linux-kernel@vger.kernel.org&gt;<br>Date: =
Mon, 07 Dec 2026 10:12:05 +0800<br>Subject: Re: [PATCH 2/3] drm/rockchip: v=
op: Add support for RK3308<br></div><div><br></div><blockquote style=3D"mar=
gin: 0px;" id=3D"blockquote_zmail"><div>Hi, <br> <br>On 12/6/2026 7:17 PM, =
Chiyuki Akatsuki via B4 Relay wrote: <br>&gt; From: Chiyuki Akatsuki &lt;<a=
 href=3D"mailto:thesnowfield@sakurapi.org" target=3D"_blank">thesnowfield@s=
akurapi.org</a>&gt; <br>&gt; <br>&gt; Add VOP support for the Rockchip RK33=
08 SoC: <br>&gt; - Internal RGB LCDC output interface. <br>&gt; - WIN0 (pri=
mary, with scaling) and WIN1 (cursor) planes. <br>&gt; - Max output resolut=
ion of 1280x800. <br> <br>Why? I think the maximum resolution should be 192=
0x1080. <br> <br>&gt; <br>&gt; Co-developed-by: Yuanpai Zhang &lt;<a href=
=3D"mailto:ssp97@sakurapi.org" target=3D"_blank">ssp97@sakurapi.org</a>&gt;=
 <br>&gt; Signed-off-by: Yuanpai Zhang &lt;<a href=3D"mailto:ssp97@sakurapi=
.org" target=3D"_blank">ssp97@sakurapi.org</a>&gt; <br>&gt; Signed-off-by: =
Chiyuki Akatsuki &lt;<a href=3D"mailto:thesnowfield@sakurapi.org" target=3D=
"_blank">thesnowfield@sakurapi.org</a>&gt; <br>&gt; --- <br>&gt;  drivers/g=
pu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++ <br>&=
gt;  1 file changed, 40 insertions(+) <br>&gt; <br>&gt; diff --git a/driver=
s/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_v=
op_reg.c <br>&gt; index 72301e0a3..ebafdae4d 100644 <br>&gt; --- a/drivers/=
gpu/drm/rockchip/rockchip_vop_reg.c <br>&gt; +++ b/drivers/gpu/drm/rockchip=
/rockchip_vop_reg.c <br>&gt; @@ -1234,6 +1234,44 @@ static const struct vop=
_data rk3506_vop =3D { <br>&gt;  &nbsp;&nbsp;&nbsp;&nbsp;.max_output =3D { =
1280, 1280 }, <br>&gt;  }; <br>&gt; <br>&gt; +static const struct vop_outpu=
t rk3308_output =3D { <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.rgb_en =3D VOP_REG=
(PX30_DSP_CTRL0, 0x1, 0), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.rgb_dclk_pol =
=3D VOP_REG(PX30_DSP_CTRL0, 0x1, 1), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.rgb=
_pin_pol =3D VOP_REG(PX30_DSP_CTRL0, 0x7, 2), <br>&gt; +}; <br>&gt; + <br>&=
gt; +static const struct vop_common rk3308_common =3D { <br>&gt; +&nbsp;&nb=
sp;&nbsp;&nbsp;.standby =3D VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1), <br>&gt; =
+&nbsp;&nbsp;&nbsp;&nbsp;.cfg_done =3D VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1,=
 0), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.dsp_blank =3D VOP_REG(PX30_DSP_CTRL=
2, 0x1, 14), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.dither_down_en =3D VOP_REG(=
PX30_DSP_CTRL2, 0x1, 8), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.dither_down_sel=
 =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 7), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.di=
ther_down_mode =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 6), <br>&gt; +&nbsp;&nbsp;&=
nbsp;&nbsp;.dither_up =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 2), <br>&gt; +&nbsp;=
&nbsp;&nbsp;&nbsp;.dsp_lut_en =3D VOP_REG(PX30_DSP_CTRL2, 0x1, 5), <br>&gt;=
 +&nbsp;&nbsp;&nbsp;&nbsp;.gate_en =3D VOP_REG(PX30_SYS_CTRL2, 0x1, 0), <br=
>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.out_mode =3D VOP_REG(PX30_DSP_CTRL2, 0xf, 1=
6), <br>&gt; +}; <br>&gt; + <br>&gt; +static const struct vop_win_data rk33=
08_vop_win_data[] =3D { <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{ .base =3D 0x00,=
 .phy =3D &amp;px30_win0_data, <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;  .type =
=3D DRM_PLANE_TYPE_PRIMARY }, <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;{ .base =3D=
 0x00, .phy =3D &amp;px30_win1_data, <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;  .t=
ype =3D DRM_PLANE_TYPE_CURSOR }, <br>&gt; +}; <br>&gt; + <br>&gt; +static c=
onst struct vop_data rk3308_vop =3D { <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.ve=
rsion =3D VOP_VERSION(2, 7), <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.feature =3D=
 VOP_FEATURE_INTERNAL_RGB, <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.intr =3D &amp=
;px30_intr, <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.common =3D &amp;rk3308_commo=
n, <br>&gt; +&nbsp;&nbsp;&nbsp;&nbsp;.modeset =3D &amp;px30_modeset, <br>&g=
t; +&nbsp;&nbsp;&nbsp;&nbsp;.output =3D &amp;rk3308_output, <br>&gt; +&nbsp=
;&nbsp;&nbsp;&nbsp;.win =3D rk3308_vop_win_data, <br>&gt; +&nbsp;&nbsp;&nbs=
p;&nbsp;.win_size =3D ARRAY_SIZE(rk3308_vop_win_data), <br>&gt; +&nbsp;&nbs=
p;&nbsp;&nbsp;.max_output =3D { 1280, 800 }, <br>&gt; +}; <br>&gt; + <br>&g=
t;  static const struct vop_common rv1126_common =3D { <br>&gt;  &nbsp;&nbs=
p;&nbsp;&nbsp;.standby =3D VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1), <br>&gt;  =
&nbsp;&nbsp;&nbsp;&nbsp;.out_mode =3D VOP_REG(PX30_DSP_CTRL2, 0xf, 16), <br=
>&gt; @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_=
match[] =3D { <br>&gt;  &nbsp;&nbsp;&nbsp;&nbsp;  .data =3D &amp;rk3188_vop=
 }, <br>&gt;  &nbsp;&nbsp;&nbsp;&nbsp;{ .compatible =3D "rockchip,rk3288-vo=
p", <br>&gt;  &nbsp;&nbsp;&nbsp;&nbsp;  .data =3D &amp;rk3288_vop }, <br>&g=
t; +&nbsp;&nbsp;&nbsp;&nbsp;{ .compatible =3D "rockchip,rk3308-vop", <br>&g=
t; +&nbsp;&nbsp;&nbsp;&nbsp;  .data =3D &amp;rk3308_vop }, <br>&gt;  &nbsp;=
&nbsp;&nbsp;&nbsp;{ .compatible =3D "rockchip,rk3368-vop", <br>&gt;  &nbsp;=
&nbsp;&nbsp;&nbsp;  .data =3D &amp;rk3368_vop }, <br>&gt;  &nbsp;&nbsp;&nbs=
p;&nbsp;{ .compatible =3D "rockchip,rk3366-vop", <br>&gt; <br> <br>-- <br>B=
est, <br>Chaoyi <br> <br></div></blockquote></div><div><br></div></div><br>=
</body></html>
------=_Part_378088_2076769296.1796646614786--


