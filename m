Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B416606A322
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 06:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VVmmvm5M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB0AC10E2E9;
	Thu,  3 Dec 2026 06:44:39 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFB5210E32F
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B354XHd2611475
 for <dri-devel@lists.freedesktop.org>; Thu, 3 Dec 2026 06:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
 Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
 3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
 E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
 NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
 d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
 +c61iA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78cvs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b3b7d66416so210275817b3.3
 for <dri-devel@lists.freedesktop.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
 d=google.com; s=arc-20260327;
 b=BO6FRd64UqM1c4B23gFikggE7MlP4UqrYa+7vMo801mXiBrB8EEfN69xupeS7jSWA7
 E8ovglIbNn0o1LivCQNcqOgVbOUkfYiHT/XQZpQmRYcxVrkbCIhBE2cLZJN2b79u6Di3
 /Jo5zTSytjpBeUFOhWkWeVleP8drvK6yMDK4dewJqw+2VgzHxaaV+A4frWlebAV4K13i
 K8shkiEyeYr79pR4LSO72C+D/No1caGWwEvQYpToSGZHPEql0+VLTeD+YRIWR1swKEYF
 BaJWZ9iUASZwAG5JZft8EdrRiCNtfS2H8h/fHUVQms4en7jU25G1nQhG/itDaDqRdx93
 vBkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
 fh=4obK1mmMo+PlknFFbDtf74xyz3jM2H9YK+L3Gkc8zT0=;
 b=MHQFR1qmFpndQtORf3WK48CxjjkPD80eC4lWIwRGn/EsC7yC+f1dc23CnqX0QHXQg4
 48cOj29kt+WQVZyvsrA0ayUdnRXXi/S1sfwC8kw5y4quE+890I1jO1V8vH+fzATmk8AX
 uxHkm2VusxQ/cxQoU9g6lrEjfIO6aVzVfhcGUocHtLS/3BgMGuldquAdC6TU3pPawIxa
 j7naQMIqyT/im0ijMCo1ssduLvNAv0ZMT9IYmJZYOEWeYljhGwnKM+9k7HXlGcpQvNxn
 l94HiPyYMJ/Ftc0K3NqCE+AwdzxHW5Ke672x6oHzgOH9H9nhPYjDHCL+f4MfvXvgW3EI
 7MoQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
 b=VVmmvm5MWN4IjyyjpkiiiqFSFcbjghc574QnX4BbejkxJ8L8m+iMWrOyMlLtT4PMrA
 WnjPHw2OZU3XO4HKdfau3hccAcjLy5AXoWZ9VRX+x+4oxHni3A7+cpNUNulfAgsUKwfi
 2rGUU9d35wPi4XiNkjdeQ9KAnn19+y5ekDAG021BvAiRVtjXR8m0tYh6kuLoMepsQbid
 wtpraeKDeUuzHT0FxSsAiigK6NFpeBEnrCEhXuKpRiKtzPjW2h+0sErmM90KSUsuKQLz
 ACTCpGDAtkIBeuUfJc1qWuSZ53WIpUyruuiPjKBJIURtle0CQmsClhrqLMrmcLtI9Ltu
 GXlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796280267; x=1796885067;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
 b=qUKnRMNy5o5WLPgB2SGdVpDNeBxoE05TpCMsztQaM0RD6iufCYjpytyo9QTVO6xEq6
 EyCTC4UKNg63yekCG3+k9klnwdvTdgPq/F5w6gjYzqSVXG4fu16bICAINLTH2aXuYrA+
 8ULHK9SaiAfCq3Ln0ZtORY4ytmXJTvQxuSw6bUpOLn1AcCgSu3HbgA3vyLQl1gGVZHyp
 hpFrhlrjtj5hgJ8fE4VWuixkjjE5wQ9yel1qdRYdNHAyXJjEG6uMzi4eWMtCb012tbso
 sbYuIlxl0hcu5OH+u+nJsKe7cllXkkqvzn2jm7rZByyyCo8gNyjiteTLBqmiF9TAqqzi
 zK/g==
X-Forwarded-Encrypted: i=1;
 AL+hErHbbajmPtZUUDfQeLqW0gaBuMeUWNSwEOvZaDmOFttK88g2TxLGvFwswPeHPgJ1srdBDWaNng8o/Ec=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8+nwkMT8qfwnMorbKQbPhNHBq+5FBHtD65hH/1pq3fwYu7SPRD
 HUGRTsTZOItRLafe7Rp7otIn4HJ6cOhpImNIx98+Xph96ojXw5VZOnIj62VBvFHM6lu2+qNv/5i
 oZVtcPOO6TfKUQ2XWgZOuv4HJdid8XhaStUtdjmOdP+SwbvExlStxOadDoVwdOpzsDDafz86GnM
 j9bFifNp7vYu804QoIHeuqdhVhP16HCc+4chfwZDAzV7uETA==
X-Gm-Gg: AZFdTZf83AMQo88LbvP0+ht0Oqny05H/TgVaxPDHx2m27DhIqsyVWJlt6hNvINZk1Lw
 GlUbUKk26A/NTlCu3OFazPS3EZAhhvVcdfb8QbGRarWcDK8ngHngjPL27pn5ckBe8dN8wRUmQ65
 FB7apqLWGXs1CpgVbqMehYBq9TSZ3VXrXi+qCm8Gz9dneJRKWiuMXbNC/8Hw==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062435d50.156.1796280266880; 
 Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state
 API
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 robin.clark@oss.qualcomm.com, sean@poorly.run,
 akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
 mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 jjohnson@kernel.org, mathieu.poirier@linaro.org,
 trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
 pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
 tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
 srinivas.kandagatla@oss.qualcomm.com,
 amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
 op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
 skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
 gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX3hzrWiY/+wdI
 OuRn9bZ42p/+ezEkre7H20a43/YuZ4gyTYm/moip/KaWGsA/qe+kzZ3C7hzppLyeyRvF8VE2m8U
 USScBMkViHaVLEdXdWUFN3LfztcBCi58GrQJbUFrZjB9j1hrGFrco2a/GAyH9VTH5TbiK9SoFFX
 zuwYwkQ3rZg8XgqXibwmcXGdltP8CilrzxIYT4SVg8xDkBmN0X71kMpblpeUYGhYKj0IpdmqQct
 Xpom5FbQLrfh11mSzWYnjwX3NeTasqrM9GDIQXEgF1QCxJon1XAJvk3frIN7uYd+qilPGcrsxY/
 dlHVXmUJ+B0KUV9bc1UX5hhF6nBgisCW1scnUAnNGO77G1RnQ52WtTtsyf/sdBDuwpl4Aq29H24
 8e2yuGmNa4ui4neG7YSaJEiDY0JTOWu5KDRlzNmda6Bxx+Y6ZBFhr3ZJq593XqiZzzjv4VvCUUd
 JZPme5Z+CJ+itH2qfYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX/YPAM8Z6RMh+
 TTVp0qUpTj1scGuyx+VB6c/EepypssIgdZgULKZO+2btOV1jrQUvBQxwK5ISCdPEUxWhpTR9Ufy
 COMx9CxVrSnByZvOO4kkijawGrknQCI=
X-Proofpoint-ORIG-GUID: J0MsiAFMx3PVt5PDTg8rIkBBndproA14
X-Proofpoint-GUID: J0MsiAFMx3PVt5PDTg8rIkBBndproA14
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
