Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B79606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 22:45:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aliel.fr header.i=@aliel.fr header.a=rsa-sha256 header.s=ovhex24454-selector1 header.b=GEadZxuM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74F4810E425;
	Mon, 21 Dec 2026 22:45:29 +0000 (UTC)
X-Greylist: delayed 606 seconds by postgrey-1.36 at gabe;
 Mon, 21 Dec 2026 22:45:23 UTC
Received: from smtpout1.r2.mail-out.ovh.net (smtpout1.r2.mail-out.ovh.net
 [54.36.141.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4AC2810E425
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 22:45:23 +0000 (UTC)
Received: from ex.mail.ovh.net (unknown [10.108.42.172])
 by mo511.mail-out.ovh.net (Postfix) with SMTP id 4jtXxf52c5z9rwg;
 Mon, 21 Dec 2026 22:29:42 +0000 (UTC)
Message-ID: <9530f37c-2351-437f-a486-83242c8014fd@aliel.fr>
Date: Mon, 21 Dec 2026 23:29:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali
 GPU
To: Neil Armstrong <neil.armstrong@linaro.org>, Lucas Tanure <tanure@linux.com>
CC: Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Lee Jones
 <lee@kernel.org>, Kevin Hilman <khilman@baylibre.com>, Vinod Koul
 <vkoul@kernel.org>, Ulf Hansson <ulfh@kernel.org>, Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>, Manivannan Sadhasivam
 <mani@kernel.org>, Xianwei Zhao <xianwei.zhao@amlogic.com>, Jian Hu
 <jian.hu@amlogic.com>, Jianxin Pan <jianxin.pan@amlogic.com>,
 <linux-amlogic@lists.infradead.org>, <linux-clk@vger.kernel.org>,
 <devicetree@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <mfd@lists.linux.dev>, <linux-arm-kernel@lists.infradead.org>,
 <linux-phy@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
 <linux-pm@vger.kernel.org>
References: <20261213100421.907799-1-tanure@linux.com>
 <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
 <20261216154650.1406363-1-tanure@linux.com>
 <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Content-Language: en-US
In-Reply-To: <3c37af9a-220e-4fc5-8db5-e8a228dc0e1d@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: CAS1.indiv.local (172.16.1.1) To DAG11EX2.indiv.local
 (172.16.2.112)
DKIM-Signature: v=1; a=rsa-sha256; d=aliel.fr; s=ovhex24454-selector1;
 c=relaxed/relaxed; t=1797892182; h=from:to:subject:date;
 bh=OtnAaM+WvoXIDR2Vmn7TfpXsfLugw4bB7nZcjXEzx88=;
 b=GEadZxuMk32toQmwRBPfMSD+kBe1mdQ5i64sNg43iREmmQveM4DVPtDE6O83QGi+ZWNNJbVUKzq8tA+xCkK4j7B2/HvnA3HQnJweHQS8l3Kc3Z2nI/bSnZsbPNJ5dtAyL7BD2lIdRlQS+Uxc8cnDnHOywu2qdFq3drC6wL0b9j6+ULwv4rdS5wXsc1nteLO0nVKxK9gErLWcvDDLHOsew6VcqkJGCJ5E5iA/cnjYxO71suwtBU0UlnTIi4Lj/8zTNgVd8hpKM9dBblTZXdkw/sP+nP3Gyk45HTU6vV9bfZMryZDRpAgiKe2JUvZBihckgGyQKo9OVxUzez3SvuYCUQ==
x-ovh-tracer-id: 12130445596793245036
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFas81Bv4eovNunLCRFcQXoNrVJHDp7LEz21k/RslaqMnWDhnEkyU8QdYN9wiMlQrZ9RDLOQewAaHgbj4y13beO+J0qMS0XCZqgqQpfOdxdQU0eZILa3S4Qq/dOFii+wG5qOpbRUtQYzrUa/T3I8cdnC9ZGDnQPxHhiLwljLjQRKzS4E/MiDz8TyAlnk+ZWd8jpTpw7TMTVYwOoBtsulYck20/cbk0ne7NnpY0yOuDOXZgGp46+lSQimS0n0PHdTU4PADtVV1fWUVRBsVKF2uOSKPwKRq6HU6KVl97J7CJEf4PC+agRp04y6pvfc9nT1bhYDHAUGVQY5w3xeBURk/xPnPUGjHFnDayPkBbSydd4PQyT3eXXdJCnpTgetbhvYrMkiHFgIx+aJlO5DcFl1rmDx/GLUlp7aGPmvlFZujl+ZqQ5AwEiBPkrjL4moosMmyJLlV6z8k6pLQewtrOXM36hPokLDLJn2ktAuLOiV2sWSlpCDhqf6jOGimJZYI7HXKGXuOnm7jXhtnfaVDagVyvmDFtbQvjrorL90+6sJ6irylSJRKzyMkggz5eevQ1sEFjQ6XZoVhdEozlPZ6M6GqpTqO6QA8tPa3XDDB/wD300DkPP8Blbp+b5cl3w92k/WxuWybpp4erIo+z+P2GG1MI/GyxZ6LCL9Rr8beEis4Plew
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
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 09:48, Neil Armstrong wrote:
> On 12/16/26 16:46, Lucas Tanure wrote:
>> Hi Neil,
>>
>> On 12/14/26 09:51, Neil Armstrong wrote:
>>> It would be better to reuse the current drm/meson by making it more
>>> modular, try to move the current GX/G12 code into callbacks and
>>> implement
>>> the T7 with this.
>>
>> OK, I will do that. I compared the registers: of the 81 VPU registers in
>> the T7 driver that meson_registers.h also defines, 79 have the same
>> address as on G12A. Only the two OSD scaler control registers moved. So
>> most of the T7 VPU code is already in drm/meson, and the T7 part becomes
>> small: the encoder routing through the secure monitor, the per-OSD
>> colour matrix, the OSD blend and scaler setup, and the video clocks
>> through CCF.
>>
>> My plan:
>> 1. A refactor with no functional change: a per-SoC ops structure in the
>> =C2=A0=C2=A0=C2=A0 match data replaces the meson_vpu_is_compatible() che=
cks in the
>> =C2=A0=C2=A0=C2=A0 plane, CRTC, VIU, VPP and HDMI encoder code. I can te=
st G12 on a VIM3
>> =C2=A0=C2=A0=C2=A0 (G12B). I have no GX board, so I would need help to t=
est GXBB, GXL
>> =C2=A0=C2=A0=C2=A0 and GXM.
>> 2. T7 VPU support as one more set of callbacks.
>=20
> Great plan
>=20
>>
>> I would base this on Ronald's CCF series, because it also changes
>> meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
>> should I wait until it is merged?
>=20
> Sync with Ronald, it's fine to rebase on pending patches
>=20
>>
>>> Separate nodes, as today for GX/G12.
>>
>> OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
>> (DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
>> node. The HDMI PLL and video clock setup stays on the VPU side, as
>> meson_encoder_hdmi does today.
>>
>> Other changes for the next version:
>> - The T7 HDMI TX PHY has its own register block in the analog control
>> =C2=A0=C2=A0 area, accessed by MMIO, so I would keep it as a separate PH=
Y driver.
>> =C2=A0=C2=A0 If you and Martin prefer it inside phy-meson-hdmi-tx.c once=
 Ronald's
>> =C2=A0=C2=A0 series lands, I can move it there.
>=20
> OK for a separate phy if it doesn't duplicate too much code
>=20

@Lucas,

I think it should be an anactrl syscon for S4/T7 PHYs.


@Neil,

For v7 can I send something similar to v5 [0] but with a reg on DT
binding. So it would keep consistency from meson8 to newer SoCs.

[0]
https://lore.kernel.org/all/20261127-meson-drm-create-hdmitx-phy-v5-0-88c43=
eb95468@aliel.fr/

>> - The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
>> =C2=A0=C2=A0 their own series. My vid-pll-div patch does the same as Ron=
ald's
>> =C2=A0=C2=A0 03/18, so I drop it and use his.
>> - The cursor plane comes later, as a separate patch.
>=20
> I merged a patchset adding OSD2 for G12 on drm-misc-nect which can be
> used as cursor plane,
> base your code on this tree.
>=20
> Neil
>=20
>>
>> Thanks,
>> Lucas
>=20


--=20
Best regards,
Ronald
