Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2815D606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 08:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VrshdOBy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bcPvHqTc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76C6D10E301;
	Wed,  9 Dec 2026 08:50:02 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB41110E301
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 08:49:50 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B97ZtoN1929115
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 08:49:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=; b=VrshdOBy1wR3oXCX
 WhlaDyg2JQmgPaDLumm8+crP3UQDfSJ2fSebwZenOrC2Xk+6+LUNSSuoK4zXPQmp
 A1vvRHw3MAlLxCweorPlFRQpWwHm/3mR7nfYBg3m5iYZlOkoCtVdhr5ux56vKQnl
 vxgerPQT9rZgalTMTmoTXXGCTFo3y+MPKc++gbgqqgB4K5PNMs9eWfYpQqRauJpZ
 JyVXWfiRcjEmXG1Mohwq3W28eRdlKDeZ66dBon1bXB6I9S4rIa08XA7r2NnTwh4y
 IOoWoUmWZSYGdz43EiQQrVPh38knWsJI1aI5+krSXhuhfxMbG5k1GPvZ4fHmiaLW
 SqGjfQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgc2v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 08:49:50 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-53630cded29so1406351cf.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 00:49:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796806189; x=1797410989;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
 b=bcPvHqTcyov3rE9nNMoimrjZNUlcmYfdx69N5KaCleOLcWemCos5wocbeEemZcED/c
 /ipFm7SnF5Nr3ud0oeYEN4PXtwRq/lsPBd+J/DAPqY99JzlSrzE7K281Kc3puHHEaZLW
 iS3zNr8WjM85+vMHzEwLfJKPQEm4cQwbIMeTC9moTUrFKB3FNKJISq+S5OiW3zvN9CPp
 gS2/vK+aNDJPFjMbWs2ieCrjqGIze81z4IUSLMKzm99V2wBwtfTN05HAMBLorho0eODE
 QyVbDZ5x8lj0WzMetVPwjvhe67AyhHxXFrNfzUUd1mS1qtLQBntgpseAcMYNYDrcskpG
 ZYTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796806189; x=1797410989;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rCLvIbwNFwznuxVomdjlgTJSFqkMwYw6Zwxk+3/I+sA=;
 b=qqKDQuNsnTD+FCxeTxlYkx1G3OdumNUKAtEd6IyHuUUAl/Ejctse1z2AraGG9NJ2dU
 N107lzHPeiV5nJwpSq1EjLafWoxAynrtiGEPi8MwOEgEepoKwc6IDmwhs8h4SeO7jwCD
 Ekv+y7HIOUQ+qjjN52PnC3583c9xN97845bPZiV2CNq/iHdp8+PnHdARfPsQv/s9E00T
 zY4mtnzpS6VAOU9UBsmDsZ9i7IqvtMKZo+M+zVeMZ6KBtwY1xvnAfJR3hiMAC7z2IOIB
 fs6pazj5mm2mBxiTmB0/bWaLAGae7ypNlTadmktHaaAnlr6wEL9cwLuVeW43rwPqaw26
 L3pw==
X-Forwarded-Encrypted: i=1;
 AL+hErH3gLhNc6YPJugOjR3tH/Zn+Rms4J8AScUnK5vUDG3q2zvgkEwp3b+jE6KKPVcrZhcBXWWgGp6lIu0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9bScnVzox3ov6gJU4mzJ/H+PiWrwZ6z8XZX1gK/3lwz3DADhOE
 ydOh2rRtYhu2dPyNBGQLSjJPY2pGoUyWdgvA5/BHd21WnC2mQGAqfHcabT8l095j4F8+hCl+reL
 pLgBaVWPb/2sG0oKOMZrYNMk094Rvuj22BpV38CrZAau6n1RpbfjLDbt+wYtL3V1BU9WZZRA=
X-Gm-Gg: AZFdTZe9kYHh9xFr+Wtku0JJyQN2StIAHFLLCPTEHhxHy0cwalLF4pWQi0VEsxbifKE
 h06StYLGiurdz5l6zt3VIulQHFz63JYLw22d6/+w+0cYdor6T5eVoUWd3WBCK5+FzvU2q/AbcxU
 OlAH80IM/8Ov2cnNhhcHAFwwWtUGvQkDFUzV6Spzexxrk9CV1f3XYOXsENTwN5zz13yIyE79MZG
 WdoI4E3jfJvMZeTGOY6+w5BDoE3Xu+xADg/TSp1qG518FlLc7d5x1tkwr5DI6n9vusXqhS6modk
 USHMhJke42XEMqQxCLSOxK/aGpvTK8bczXLkxDKEb+yR1mYghQfcvptK4EFnnZlqi8i5E6Od+Tv
 5OvYVmJTaGXh87BzeODIwZu4Lhsz6RRR0ArYFsAGdmXOfQt7X0Ek+prjEc/nAvD24u7W3Dg==
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-55e7da7f031mr23276161cf.5.1796806189364; 
 Wed, 09 Dec 2026 00:49:49 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id
 d75a77b69052e-55e7da7f031mr23275991cf.5.1796806188947; 
 Wed, 09 Dec 2026 00:49:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597c9995csm60128566b.84.2026.12.09.00.49.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 00:49:48 -0800 (PST)
Message-ID: <14f1bc28-7872-4632-91de-159f709116a1@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:49:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/msm: drop unused GPU vdd/vddcx regulator lookups
To: devopenm@proton.me, Rob Clark <robin.clark@oss.qualcomm.com>,
 Sean Paul <sean@poorly.run>, Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-gpu-defer-v2-1-1795f788ff68@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: wj6CS0Efy4nQYLKd5Q1DPEOlHze4cCr8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX0B3BX1jxda9E
 u/gW2rBNIx//Xq5oONor91R8lKW5ZQ1EMuZzrbb9YTSwoCjEBAFh3AixB+hvBq8sVALUGKETeQV
 uxGV8H6A7zN9Vp9tdCsh4VJ72SWq1ZCLvO0idUrrXFeModgpG52wvjWXw6uG4I3NQzGZkO+F6AR
 cneYZ5C/caAmkv1li8G1siTNAapbj/20g3/m0bcCuwHtSGPunZZCjLVhO/kyVWXk9a+zhzr39Yp
 UfcgPy8U4BKvWg16PKEUodhXYbCvpQXMHeSXLgoWNKyfoZEAczRYC1NhPIGyrnoA0UAYrgeV8b8
 OdaoJYYjRR0LFLJnPCO8t1MIFIFcJRLDWcjPH9MI6wznISEATeOdP4ZIAfFHdO9TeoF/IdZ+Ton
 YHYD/k5OVcnb+NxqqNff7chc51FouMXlYhGszpUGpfOjfpIqN+VFsW1UtMjjVQ5/hu8k9oFHZPi
 saXz1VqsGAOBJFMo7sQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b19162e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=E6Sb5jVReQ8hLxIMhd8A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: wj6CS0Efy4nQYLKd5Q1DPEOlHze4cCr8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMSBTYWx0ZWRfX5qhdhql+Odf4
 t42zXplhtvddG0Sy3pCwrFCw+rH1uzw6YpD/1gQT7U/5a8nMm97aUyCgXQ4SeTxMQ4m3yQuzq+t
 O0lGawEkycQ1nqm8QuxrvChw5bUK5Ks=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090031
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 7:43 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> gpu_reg ("vdd") and gpu_cx ("vddcx") are legacy regulator lookups from
> before power supplies were modelled with genpd. Neither supply is
> described by the GPU binding, and no qcom,adreno node under arch/arm/ or
> arch/arm64/ declares them.
> 
> On genpd-based platforms such as MSM8937 the lookups only produce
> "supply vdd not found, using dummy regulator" messages (and the same for
> vddcx) during probe. Drop the lookups along with the enable/disable
> helpers that were their only users, and the now unused regulator include.
> 
> Removing that include leaves msm_gem_shrinker.c without the <linux/swap.h>
> declarations it relied on indirectly, so include the header there
> directly.
> 
> Suggested-by: Rob Clark <robin.clark@oss.qualcomm.com>
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Good to see this go

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
