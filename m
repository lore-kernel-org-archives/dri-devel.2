Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AD31606A33A
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ody+dt6X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5Oy1m73
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 54CEA10EDB5;
	Mon, 30 Nov 2026 08:46:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4F7410EDB5
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:46:26 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GhfE787200
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:46:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=; b=ody+dt6X4MPoQKP9
 s25nHzjqgqK60VqZNlJk+tSw9GOI+vY/V0PnWpsGnd3gwgTbgmZpUuuN9ksF/q9M
 JN4zxLiFSBYvpqqAp523RT+UcKC2m7Uh3iV7PLPjp/EpTRqFIhgSDTFNrvfmjrOu
 XOdBx1zemVawmV9B4owIqwS6NCdphGv2NqUe89y+O4MjcHlTzx6JrbroVQhB9mCW
 ZTxIgH2fJNrRlb5/DTllRn2r9rPUC+HkvMIgii2P3Wn2OdouPolHZiAf1ccQwjWb
 f431etT0mMX1l4Nsubk8/xQhPHTs7OD5zO6Oy/cs70H1VstcPYcSwNOECFrxzvJg
 nezjYQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89daf7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:46:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-53635fe2335so15014311cf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796028384; x=1796633184;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=;
 b=a5Oy1m73ubZ4HxD24qTtU3b6UPs9oKAluYZ7Xavj6z9FolErX5SfTAVDZ6ANfDavUc
 wUJW5jHWtSQEIAP6fPbsqsYOPJDe3V7SDeuaZpZqDmKg0Z2F+vu6NqpTrYws8Dkdraqt
 tV6Eb5GDEAwnRv3z1PvKZXZXlOLHynkiLtEXEJsjpPFZb2Rds9rQYSRmteYsq/yYiQs0
 LtWNK6102128D9wHNJ4mBEYZ+g5w7CLbua0Ir0ctXloIy2nm9mvUax3OWLRCepf+GcDr
 fh2Ti7CmpwaG1elIJR9pDXwNYbEyLc/ehl4SOXXipaXdq6iPSD2AVv/dxUyPUfTGr0DF
 +QQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028384; x=1796633184;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZOptZw/y7XaQE9tVIJvFaLnq8y3aMYCwlwpJGp99BEQ=;
 b=C7pWgaqWNUFL1SqHqTfSukT73Ckcxz7HWSvKuadf+55IE9Yh7VN0Xl8fs7snEUm0jG
 cTBCQFz3ZC//k/D2NUwVtJ6hWkoZTFFEwGBEGE0gg++1ahf8xz+JLRRCDb5BaOAFfbN1
 r48+NmzVfG4YXP9Bp9A444wccutYe2LqhMFIAohZMZg0IoC4whA2fNDrYAsXfO9ojFXh
 ZsII0Kq8n7hH+x9N6JddAOaB1+TRxbd0/iMLXhXXg9jD8uDhJjrQraG6R23AGRGpJilo
 jKgSK0SV+HRxCUxohEccWhWYuSwOgm87HaIoIookMDDjqadvZhhPXv0yUJK/NdEpvmo8
 5uNQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHFqYEgaBERIAbfMGHciLidHC9kWewWQm661CifecBQqELpaJT/fmUPqfDtX6mJx2L0R7pt9b1dE30=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8pQ4lqpcWC56qjAiO3lU7XfmFJFiVpBjdGqEorlKI6sahDeum5
 tuQYVD8wEY2C1YNc6RxC/jWyHYsjJtAJJzPeE996LcEgIOcgyPJMf3IVpKttnkjod35NaXaE+9J
 EZPSxi3+rkT56RR1VbSt3d0W9r5bCqcEE8aB7WafBCp6egD+5Yd3gEGCozz3ahGXbkWC7T+g=
X-Gm-Gg: AZFdTZfIT2YGN2KQZ2qHJVvx3/Bma/xtLYF+uPk3PMqKBhZNd660Wqg3l8n4m9H5Y0E
 lWsDuxFiUP4fOldD1vj448nSoJmTI5OmFkB6V2miygr4eSJLMjkN6abKSOOBtF9vgQS62d+8f9U
 UWB3HcYEKTMKvV/Pe3nFAmYUYTCKaA3bzd1gOU/9jg6n5dvr1ohTogEnqCctfBqG7dCdkEex5C4
 zZet3f2Fz39UxqVtOkxnxTFCcUxaR8tSpRltK8TalI7QcmNYvkCFEco2XuDNr0R+U62b/lx17kH
 altWcyo64Aza1H5UHVEq/SA7IH+as4R2lp4mx4WgeNe/9uMfLbHDi3Qgzp0Ll7k2KfDzb0ro2da
 aglkBILD/V+5MMuPhoHmqsd1d6ItPzCJVucUl8PkK20IjQ3+C7fDKcQ/6a4jHRN0zxd3aG40=
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id
 af79cd13be357-949ba96eaf6mr4747986685a.3.1796028384191; 
 Mon, 30 Nov 2026 00:46:24 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id
 af79cd13be357-949ba96eaf6mr4747983985a.3.1796028383663; 
 Mon, 30 Nov 2026 00:46:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae9dc7asm1149416266b.41.2026.11.30.00.46.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:46:22 -0800 (PST)
Message-ID: <55b0439b-c30e-40eb-b6f7-13629d5117b2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:46:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 04/14] drm/msm: order the display snapshot sources
 around its worker
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov
 <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Archit Taneja <architt@codeaurora.org>,
 Kalyan Thota <quic_kalyant@quicinc.com>,
 Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-4-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-4-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: qT1Zi5Djj2mkg22qhcMl0QWUbM8HrTT0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX3XX+CK1hVSka
 Q6iCfpw74IJLXUhuZ1r0kmL7ba6p6N2PqRuzuz6x7H5+mgvYeXlRmZLXBTVsqCRjT2dXHppLuRx
 WePtVD6J0ufmTJnYYWfBkgkiUYUbrSc=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d37e2 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=-IXtRQx2n3FGC9RCwc4A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX51kH96bKyPkB
 0YjyxSfqubj450emFva2NBXLPYxvAARn/YRwDlcwyF9IritGfd6wvbx63e4Xzz84tUJVZxn9XYn
 IEAvje8YZOlh+FJmwPem+dNZNEAfnAdhwtZPKvPLPN6BfByp2hKD4CcX/MyJY27N/BBtu4TXz/O
 GJjnRzknMJv7dkW/mJpz2+kIwGUmiwlOziqtfV40V7by0aEOjYZWocclOG6ZrCvVscXwutOpw7e
 301ltpluKUJJimzHHBN91I/iG3sUYx+MzRwVjhUueh0CVMgF2zhcQgKBUtmFG4QOk5vncLyjb2C
 2eOcPCrBtXKB5uINFG9oN5LSRWPty7gypwEZZlABGXq6Ti1L+WlQNA+7YGdMNijM2m5Ag4jQOgX
 tuXY0RPGZxhWoQ3XZpEHROvnTyjN7Hz2CqtEB7mFQOHCQOWAzdCUG2wFwFaRL81aNz5y/uTcPjY
 tl5N6AqqVW56tCgEgHQ==
X-Proofpoint-GUID: qT1Zi5Djj2mkg22qhcMl0QWUbM8HrTT0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> The display snapshot work is queued on kms->dump_worker by the IOMMU
> fault handler of the KMS and by the DPU interrupt handlers, but neither
> of them follows the lifetime of the worker:
> 
>  - the fault handler is registered by msm_kms_init_vm() in the middle of
>    kms_init() and is never unregistered, so a fault during kms_init(),
>    or in the error path of msm_drm_kms_init(), dumps a KMS which is
>    still being set up or already being torn down, and a fault after
>    msm_drm_kms_uninit() queues the work on a destroyed worker;
> 
>  - msm_drm_kms_uninit() destroys the worker before it uninstalls the
>    interrupt handlers, so an underrun or a timeout in between queues the
>    work on a destroyed worker as well.
> 
> Start the sources only once the KMS is fully set up and stop them before
> the worker goes away: register the fault handler as the last step of
> msm_drm_kms_init(), unregister it first thing in msm_drm_kms_uninit(),
> and destroy the worker after the interrupts have been uninstalled but
> before the KMS itself, so that the dumps still pending run against an
> intact KMS.
> 
> A fault during kms_init() therefore no longer produces a dump; the KMS
> is not complete enough to describe one at that point. The handler is
> cleared with the kms argument left in place, so that a fault handler
> already running still gets a valid one.
> 
> Fixes: 2ec5b3dc18ba ("drm/msm: add disp snapshot points across dpu driver")
> Fixes: eabba31a839a ("drm/msm: register a fault handler for display mmu faults")
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has concerns

Konrad
