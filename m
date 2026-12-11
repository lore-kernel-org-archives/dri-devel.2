Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D42EB606A325
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 14:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EoAZi8Vu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 493D310E3A5;
	Fri, 11 Dec 2026 14:50:50 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CEEAB11345B
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:36:42 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8poM7904609
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:36:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
 1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
 rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
 cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
 hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
 BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
 VQAF8g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bpat47-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f033dc37cfso8725405ad.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999801; cv=none;
 d=google.com; s=arc-20260327;
 b=UvSQVeQnNO+tX14rUs1uN+EcqN2G7rWm4vscMEy0XAuT5DOp6LJIbTVzdgIT5onnyP
 WS8VIwsaF8syibooNsEv7lNLlyfZkXbwdmvLhE4dRfeQIFvzVekUUkxUUxSziD17GZPh
 LXhW4cvy/xBuFOBsntpmjkRSPjLhSLxi5DU1EQVCEP1p+F3aQ5+YD7MFQ8+K9m2HAwnS
 rQfPDHT5QUUv2Bxb/wShDQFQZPLWip113Bkle961VEN5d982+2gD0awGweD0hmdyyfa0
 Or01mcFw2sNTgg+kaku3ygtR8f8ZOoyDGuzb1bMhVGAeD3Y9luk7t5kkE0JWC+CXQYyw
 cPDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
 fh=6fYzvCRARwcuEe7aOnbXptrWN661xUI+0PMG1uwX2Dg=;
 b=U1kFKeIky38+duq9dvJ8XNcVi/IFMYE3wJWexfEB1eYiRz0Aabn1O9QtCi09mAVbjg
 w9B9nKKgWYXWTU8O1GXIssQ26TaLjHlxZkjvlGMz7deEhGULZPGt5p52g5xnL3ez+eWz
 M2pm1vhF9BevK+sfhiCP/NlM1PM2qGtYut9ySiD/D6GNhwmF4LbX7+GMpsXgdTJXcvOY
 m6dSTuVRBbHbKlJxru84aAdMbSXiOxdRoOsPL/N5nGv1m0Y1JV53U78+3uSwhI7iqwzC
 IBHRS7b4hMLwJITyTwffG3PKwZi7XcQGWMdf+LSISeq/AkexdZApyZlfw8dsXTmHMhWM
 OPBA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796999801; x=1797604601;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
 b=EoAZi8VuYu862QZ4UqwtEXwr7maOuZkiL1S+qZmPswqmPXsmbgfMAWdyY9PQtx8M8b
 CRsBKDfOA7lHWbJo1XLIPx/QJIeiGXgWTnPPJ53UtIajXHz73+rsNuzlL/XcWq0UkkYn
 VGpURw0vSkLKa86IEOtABm6j/MROsouUp51mgCDdFoNE6JnsnLnm/Nwn2Opz/RqvRoHo
 60TTQGNcQEUoHxjny8AY85M3TToIMOVAtRgV6d9zjbqbzFiVLZL7UY4kEXYLYNi+6u2j
 ypQ7CFHHhgT5IEF/WuZhEqUa9H86rTvVufM32byNg6HxJVJC6rTcAooHbwuiMWsES5ko
 JutA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796999801; x=1797604601;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
 b=Wgwycf2S85SOL5R4rmjA2idtbkPMOVw9itzzqZhrz/qZ7gv4UQCwHdY6oOyJoNkOMz
 NkkNom7opplEpRbrXYW8/YKvaXnr/zpWtbJ2tN0DKEjJSQ+n8wBnLGSN5ACnp2UMpH4X
 bWhV/ToW7xjA17qdriN1187RJuxgkWqumikOUYp6KRd4brXqx1PFOtNk+M8tS851KVfd
 pXeIW5MNwi3n8NrwuD7ZGjzRmMSl28UyuusB2LlC2mXy60DiBbtB+6R8sx+L1NVxI3bM
 ZgMjN7yXGw5Y95HYsWjpM0uROW1ZXUtB36cXYRjcxg8EiBX4YcN7cxZ93F9m/Y+EyHe2
 M1bA==
X-Forwarded-Encrypted: i=1;
 AL+hErFI21JPEh7sadcyz/SRwRVVLjETGmmDPGSQTkIjjZOGAvYl1ciXAjcqVxFDVoNxI0nBWrWrgdjVnkg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFIhe0Ugxx4brDHvtxdKGO71xYDBm4lczl97nKQtP/pGf9XGeSB
 Boaq2WF4uL3su5Uu1QKSTDB39qzmW8MAMm3ipg/juDZDZvOzLlnOBBzyG79Sjjij2QYGxoBHNFd
 lbsVgxp8LSoueRpiqHZjM/eW6kmz73lt1+Q98xJAvD/Io6gVuiHH4igRlgpT5F7QU+aoF6BLzId
 zRpeqlPBdJR2nHTqx4BX/MWN7WDN5cj3yO+AbGvP40vuwAYw==
X-Gm-Gg: AZFdTZejIcKO3zlg7USiy1NPfx+1Pjx4silGoB378XnrTSdUKmcPCAzbtvUiV/oNAXH
 R2pYGGjIISuYRfEKWZIW/krYnxIcw4iInwgcVE5L8wI014KPWgFHvvNvuOWSIYaFQsvpURAO1+2
 hzQJVO3VXWc3BZqhguZhk/p382Ze78mSGd7Dy2ZPUUAz+vToyjBwVPW2PUYL8fFSl3EEkq
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29221015ad.28.1796999800499; 
 Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org,
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
 linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX3pOJo43TsWtF
 LEfbzPo7t4K6NT3c2I2MHmX1x3F2G6dqEE8aevIA/Z8KTs+8C+byYjp3XdEbyfWQJgdkIOKhu3X
 7A3R30QBBuqxvovQOr96p8JTIDMN7/Q=
X-Proofpoint-GUID: ItIUUvoXEZexck3cJcatwMfJidFm_h5u
X-Proofpoint-ORIG-GUID: ItIUUvoXEZexck3cJcatwMfJidFm_h5u
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX8Vr9HE8wpzXO
 GVYN35At+VlC8AoutXQybDIozeQdd89zdDEMcozx6Qd/2MH2L/uDLVuibrb+iOizAtEs8i3NDw4
 qJSkGMVSA55a5xjaEvYDC/XEjj4n2KIBoUSlCAhnmQ51gRNnHKuzDCtGhs14WPNFYDDSpa1JYL4
 ljYIjUaxXwA4BDNXm81al/6XJ8AhEaAxFJ/o1XuofOtEowAZ+TioKSD8o0nDp6WhqUFIOYcPYeN
 AdeFr2KbSpiqrqv088ZIwZ8VlVWqTKRE8JUAB12nTyikCX/AL+I7McQE58jy9ZEKyanXBuBKixc
 TDi9xkWnKhBUtZPFIx2pLAzo8+RSgdzeqW3fSMnvPxdSWTFq7n/W64XhU5OfSNelsfkQFDkpO/O
 7kuE1OUBKOs4pdUudlFxrwnrO9nezdyBiNYlK7/gC9rVpRSd61HstYL7uAKQisFEaiTe6yPc8+p
 ugzgdsagklBqEn3Cm4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> When a power domain is found already powered on at probe time (typically
> the VPU domain left enabled by the bootloader), the driver registers the
> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
> are not touched.
>
> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> bootloader that enabled the VPU without waking every memory block
> leaves those memories powered down, and nothing in the genpd framework
> will wake them since pm_runtime_resume_and_get() is a no-op for an
> always-on domain.
>
> This is a preparatory change: a following patch drops the explicit
> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
> power domain to power the HDMITX memory.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

This looks like a standalone improvement for the pmdomain driver that
I could pick up for v7.5? Please let me know if you want me to queue
this.

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..b3ae5cd7bea8 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_doma=
in *domain)
>         return 0;
>  }
>
> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
> +{
> +       int i;
> +
> +       for (i =3D 0; i < dom->desc.mem_pd_count; i++)
> +               regmap_update_bits(dom->pwrc->regmap_hhi,
> +                                  dom->desc.mem_pd[i].reg,
> +                                  dom->desc.mem_pd[i].mask, 0);
> +}
> +
>  static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>  {
>         struct meson_ee_pwrc_domain *pwrc_domain =3D
>                 container_of(domain, struct meson_ee_pwrc_domain, base);
> -       int i, ret;
> +       int ret;
>
>         if (pwrc_domain->desc.top_pd)
>                 regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain=
 *domain)
>                                    pwrc_domain->desc.top_pd->sleep_mask, =
0);
>         udelay(20);
>
> -       for (i =3D 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
> -                                  pwrc_domain->desc.mem_pd[i].reg,
> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>
>         udelay(20);
>
> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_=
device *pdev,
>           * prepare/enable counters won't be in sync.
>           */
>         if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_po=
wered_off(dom)) {
> +               meson_ee_pwrc_mem_power_up(dom);
> +
>                 ret =3D clk_bulk_prepare_enable(dom->num_clks, dom->clks)=
;
>                 if (ret)
>                         return ret;
>
> --
> 2.56.1
>
>
