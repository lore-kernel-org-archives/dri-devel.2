Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 141D7606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PBXcG7j9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/ATTSeS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F70310E05F;
	Fri, 11 Dec 2026 09:08:02 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 720B410E05F
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:07:51 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BB8pVEU3513026
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:07:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=; b=PBXcG7j93uB6bN+l
 rjGAmcFjnath1LHLKZIrxV0HkADdNhd4y4H8JTW6s3Ec6nZMS9npdXs52Q+frx12
 dVad/v0sihkpAgy8rLZzMJoLaLfjOKjUZ24nUCWnydwLHJyPjLNfgSWlwkJK75pt
 ztL0TEy80jBiQ+r8NEDJQK19xq2acIDTXqawNCNP0azISglFn2Zi0DSBSM3J3fRF
 /nlqNBQ6SHAA+JEpHsZ4av1Vgk6cgRDwpwaZRiACTdy3w/YkWcscIJ3Uv6a/2rTW
 V6EHp3vJ/bfeWTtNAYBUKwUtAG5meJ8aFskQTYxqiSxZUjVVN4ftdTGI+sIMtGDx
 OMXlGA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdajt5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 09:07:50 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923d5f78210so12958076d6.2
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 01:07:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796980070; cv=none;
 d=google.com; s=arc-20260327;
 b=OURkEixLP89ykfU2zHiLLq5ueu/lly/6ifKNs7fKKYH5tg34pxjT6uMkGQacau6RPj
 DRpSevfn2TBcYhhGA36034HmuhNLwxpascB0LJOlwI4YFy/3u55DB9JF4ZOulRkATpLu
 sWb2zS9FpSoVCXRS6NC7NGcjzyDcOr4yFMO/tcdcsy6csLRk0kM4skcmChH9Ia+8F38c
 33AJhNBkGj4whXftLIbWEINUgy2Ql+LNMYY/RhLnT6k9ObxoLbzTIXMwpKu786BHa6In
 DChNuSM8GBKjIvveknOlCdVFkTIjLF5W2yr2KPPMbp4N/3m74GNQt7n7UQjXikQCH0RK
 PM5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
 fh=x7uRyIDk4n485EN0vcWDAAgYkYHbJBSsrIgh7KCc6io=;
 b=GtyAj7SIlVpJF6A+KGl22OTP7GwH2FayzIuu5OvjlHBrUnJRJkE9VMifQ0X9Ujj5pT
 BwXhVTj19jI/uctLv/sQE9elhKM5WcsXihvTK1GEp8nsoDJoRP436g9G8fWtfKNgST04
 YM2Z1E7DHfqv9oTv+/AAYO6KKdKI7uib4CjvaBZhfDtJOFY03d0w9csnfIMXOEijIlrv
 LCHM3DcXWp7IxsXt2uWyHkDRtBn9d3kB4bOBPwBKL+VcAl6rnrX92ebMTmBITyE18rIs
 0egPpToEtQuDoKgU5IoJBV0t0xW5o5dVRSM8Ave4ol4g37bhWVBKSwT6vrwXJwC66pFr
 Cz2Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796980070; x=1797584870;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
 b=a/ATTSeSmoL7R0DcXBMTr5PWbdox3e3/qKWSFeLHg7CNrQNPWrvco03ZlTb/eOHQE0
 qc8qEN0ykCqKvtRtBYxWrAIoZUHUIdwAlWAS7cTifdM1dnAZZwukJU8JdksImDwEzEfe
 sIO54xkZPLfS5XYTKcUtwYwOs0wx8KnlOeDruOtud7IaqhWGvrkTMdQKF/K6QufmzO/x
 hJ6qzMy2NMoD205BsmJyXrYcHSbxsWnkFxKmKTTrrPQSY1+o5v2Oo0H5Pnkc+kWp6Ntk
 5V3wMnduew2lflClukfVjhHBcoSrVAVaJsPqMbNhM0qoimObwwilne0G7f0K9LB5oYws
 e9Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796980070; x=1797584870;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8dTUcWGdNRZL6LukoJYOarzcFdrq3lmTDbqaRHsfZ/U=;
 b=ldBxW3XnidrXa21m1wbWH2+S8cZsNxRUaHoYsZrt+KyhF19o8DIwKinC2DTc+GyS3g
 qcIjQkGNk/cUxUpsKQe81FLNM6KGvKSgP3rnE+CFDB+eRZOf7tu84pgiah2Xs3NhRCcQ
 oY8z5X+TfS+l2hJecltVbR+5QYh3iEbgIuuKy5nKHv/ddCeas3e9iuFBqJOBhz5tNmER
 2kkQxute0PrVu+eE7cTRhD0bEgzdREReItr9TWSwPsi+ma9exFrIeVU17Be79dmEL6rg
 eNy3QmH7wzqa1w290LBrSm20tcxnzdRrpmbbA8l9xcgN9RvNfN7qbspn6vzA+bGKMDk3
 ZXIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFARonpRGEhdpGtBVFslXlbmQ8RPCSvYzUqpgpR5k3Fa7AG+A7mcztyUCO4WuSS4OkPpLjRiS6ZmgU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG1ZDslfcTnb2ROQdeYXxFWwgMouc/nw7tMyRjsbFyR3BWvYLhU
 CMlsFhzndYu++OszVayg3qBo3O/1S7YkkPrAysm1QpRlGB87StxzlN+wYtFJMwPxytAfYhH/eY7
 UtMGv5YJM73l45d8x/R+gPKLHmM/rvm304Ya7I2cA5lYxmEr9lfPXrqKneSSMECID8BdKlU8hSf
 I6FbPPGdAKQ8qG/nSm99F8BXjE6T8R4r4aF/FOXg7NNIRMeg==
X-Gm-Gg: AZFdTZd74IZjSjMA9PWFZxU7X7i/FDW5C/Sh13WcNZZCBo0L3/MtQ9tri/+v/wUJMB+
 vFBcxMybu8oCi2p0YJKx4DAWqnp/I6Iu7XzCCvJJoZk7Vldo5rbmahbuBcMkFupsonETUX5QAIX
 2nrumTk8K46M8eQUWsfVsiwz0hjhGQc6Kw+kRVZtU0BD+F+tP1i/7qivXrs/wpDYVn/mZQpO5s4
 aHbpU1z9irDBYh5As/dYLq/KtdQ/eiBY+xiDV5jJqH4sD6K+dddMI4YtRHNyJh83T02Ltv2Wi9O
 VxHDS1YJRg==
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr25998886d6.10.1796980069531; 
 Fri, 11 Dec 2026 01:07:49 -0800 (PST)
X-Received: by 2002:a05:6214:2e41:b0:921:d2ab:4e35 with SMTP id
 6a1803df08f44-923e5280815mr25998386d6.10.1796980068935; Fri, 11 Dec 2026
 01:07:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
 <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
In-Reply-To: <20261210161459.642000-3-r.mereu.kernel@arduino.cc>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 10:07:37 +0100
X-Gm-Features: Aa3M54oOuMK3St7EqUU4XGiVD7C7fGV_S3bUUiVjpgu6m_s1wVgOPbbV5tV4LrI
Message-ID: <CAFEp6-2rKM5q4Ntmu0M24igO=dDdnPH3RWK0vvfqE1f-T_NQ3g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] drm/bridge: anx7625: accept 32-bit I2S sample width
To: Riccardo Mereu <r.mereu.kernel@arduino.cc>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Xin Ji <xji@analogixsemi.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Alexey Klimov <alexey.klimov@linaro.org>,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: ExfyU3W0WhNF4CuMPsEzYESKWAytP0Id
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bbd66 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=0TDyzdgtnJGO0et78JkA:9
 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: ExfyU3W0WhNF4CuMPsEzYESKWAytP0Id
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfXzlkLqZcB4UbI
 4fMgsMMpzL83/olfhhNQwfttZIwEPyHH2RcEpW9ISgkCY7Wb8h5M2d2B0i2klycl+WYO4IW/da5
 +rNnUHESDO1jRELq0lnGDPyWNWLtAqROUb43rhgxqpN2cD2rQP5/YWBWAWh9CXrVyyFzKt1W0Nc
 ux2ZopOzcvAXKzie0DFSk0CuJud8DGppB2Y5bfS3wYdesOR9A9hD8I3zppmQbjE4H9L0Hma1/He
 ris29lddQw7VDaKH8xUi6mzIZ2kkPmCAzRhszbb/2T0/ZW43P3tLpl5klD2tbWlLMI/iSlzhewp
 rVQ3egXhSdT6h+vc36Hkikmc9HzIwzA6bTwdU3/VyQo84tCc1Gz6CqxY9md0c5gNnZbneq+/Zri
 0PJjX+3ZyGob5weOF9s5ijX4BjC1baiFsjt8xJ6sTGPP0GRi5mHqXh5VTrA3l+TAIvUOHrZNmK3
 WLVtEx8Rh2SWlurSRfg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNiBTYWx0ZWRfX5BQICpsA8ItY
 Wc2tgh57mAB3h6RJTLvHJX9kpKD3orCcRl5UDMRyLR6s22VIwb3uBOi1ysP6Bv7if+PnTpkDfxP
 FsgH2+BOUEVyKj2IBX+FH1BNL6kF/ro=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110036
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

On Thu, Dec 10, 2026 at 5:15=E2=80=AFPM Riccardo Mereu
<r.mereu.kernel@arduino.cc> wrote:
>
> From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>
> Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
> 32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
> from each slot. Right now hw_params turns down a 32-bit width with
> -EINVAL, so these hosts get no audio at all.
>
> Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
> widest word length the chip has.
>
> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/=
bridge/analogix/anx7625.c
> index c3af88e14f8b..cc76000c0888 100644
> --- a/drivers/gpu/drm/bridge/analogix/anx7625.c
> +++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
> @@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *d=
ev, void *data,
>                 wl =3D AUDIO_W_LEN_20_20MAX;
>                 break;
>         case 24:
> +       case 32:
>                 wl =3D AUDIO_W_LEN_24_24MAX;
>                 break;
>         default:
> --
> 2.56.1
>
