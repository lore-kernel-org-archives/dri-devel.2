Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BDF606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:21:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VCEHKuJ1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DtXCQKLV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BC95511244B;
	Wed, 16 Dec 2026 02:21:36 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BE12112448
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:21:25 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG1bXTf3734588
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:21:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=a5tx2lShPP2wsTa1tHvglhJR
 wEUVOzr19372InCeUU0=; b=VCEHKuJ1lhNVaEeH6TkeUbyjvmSQC9hUxBg5kX75
 uMADoM3csUIxW4VpWfHD7pv3zbdW531GVh8lCtXRavgza5GQaHx5hDr0wcFHFd9l
 bQgK8oT8VXziUp2YcsVEL1tF3PbVZ2GVnQdkaIBx7uxhZ4zD8KgoWcgxC9kx3BPD
 rsBM/lLjc3uzUNwJ6onwPSPH1VW/Y11bLgHoeupIujSq1+WPyg6d4XKviWLV0scK
 Ws04SBbylCjrMnmoO1mIByUIQLCVcw73JqE7rdvgQF7Gp/tYCIyOElXX9jAyea2r
 03zhPdrgeJW6mw/qjICxeG0PxYuR9c5Cw0v6p5E7X/fRfg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk6yyan0v-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:21:24 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a65fca25so1816413eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797387683; x=1797992483;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
 b=DtXCQKLV2/E8Gb5U1AKRBIKjPetfpPR6BVYSlaxuiCAuXBuvv1ZdeNdGTnW0NK2iJw
 GhtYEBWIrfDEGvz9vBhr7oRHP4FxdrGb5Ps9stEGes00FBxhhLgP4++JD48n6NVzodlj
 N+NCPpfA9dIT0ripXJD2TcyjNUum6fgdEWPqceAegpOD3vL04/2j6BGlXxTKPpCwG3PJ
 karQhNifmhHkj7EBBmyAjZ+NsHDBaBvixE7i+7gLZ7xrLO/4GiFUJbWPxv5eUv+gfAiv
 a9SmiEnkgfWC9BdKfk5Ti3l7lF4zgSqXowCdc5/Yuir6qfU5OSNmF5tFFEIr2Eifv38n
 o8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797387683; x=1797992483;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=a5tx2lShPP2wsTa1tHvglhJRwEUVOzr19372InCeUU0=;
 b=f1/hUN3ZGwTtC6C1lRmEmRR+3oTjbhQDB6e4/mAljxr57jcg++Qx8urUArPoS/QGRb
 XCqpVXY+J1V08OvcM2rpoV4l+TWZsShOoGqSdPGloEi8cgJAXK0XPTLdl5h/bIRJGXeh
 K/3lGWmIZlZSlGU8cX9/QF0ENydbertSWCFXrrAymO0/EAh/ffz+Z7WS3/v6UGS6Hw5J
 aoXhP6Ta0UZwMDV+Th/5wrCig0afqSvo9PBkKw0oyxnamxNu/EolbpS9dVbE/fSNOR/3
 hAO3XVdnWNViIpSBAaRoqU3oTuQ0IyvwG+ASdtuL+kcSNQr5VQyG3Vn6marRYBvG4OaC
 pwnA==
X-Forwarded-Encrypted: i=1;
 AL+hErHAXz/gBPUXeqYCIOCgUFMGNKVNo3eqqSGcxC4yGIlvv6ibxP9Cay1z9sdkMucYA6xOxxcb0ZstlxM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHH1F2GDv+WPFerTpKkohi7cwVc2DxuhqVyWOUdeNjFMwTwhFY7
 kEnBNcKk975y16iJux4Ws7NfNTDzdm0v1WiCwVyPMAcsENsGV5BYJnxGgt4qG4UP+Eq8bfN4pBF
 oSkfOEDp7k2ZqI/Z57PoDvBbU1zm6xHOLCPYcY986vmjj3oc9vb4Xl3w/n4cje5i9UnNgqiM=
X-Gm-Gg: AZFdTZe/2JFBc+/F79EGq0XtzfGnWUsMshDCzWJZrb1IpRyOjdI9fbNKrSk8nsJfBjR
 Zt6B+ozFAPot0/iR9o1YwLlNGropl+ekV50bHQ1UOB6r+b/4X0wtn5CfsEezoe9UvoI3KSrc12o
 O0SZB60I9P6jNBOcYvREusXUerr7JpYt/shOw3s8PsFv71YWWKSMvlxKQViGjPTiL7uVd6aAt2O
 ls2Qn+0kI0I3kBAIjsF67E/PFexR+uPTbLlaNWRhDUJU6hdz2RqQTpfobb/hqZ40b2VIPGi/02d
 dighTeFhYruZzmnSnIATOf20CTJ+bDrdcQCKzQvs2BmcBPxJG1D+Eryj/A+olAr0dUlBbRtkm/b
 jFPmtud4vo7QxdRV5S8rVpf+qFsVpeX19GHZw5YxZtNpjBdRX1kJtoPWB2ryTIHWqhAYJQLNVjt
 YC2nLUn9Xytp2o/CGZ/xzkfT0j7n6t0TX6nE0bkgfP
X-Received: by 2002:a05:7300:3b03:b0:386:b0f2:fb1a with SMTP id
 5a478bee46e88-38a57699e93mr700380eec.18.1797387683242; 
 Tue, 15 Dec 2026 18:21:23 -0800 (PST)
X-Received: by 2002:a05:7300:3b03:b0:386:b0f2:fb1a with SMTP id
 5a478bee46e88-38a57699e93mr700326eec.18.1797387682511; 
 Tue, 15 Dec 2026 18:21:22 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a4d8e370csm6222820eec.24.2026.12.15.18.21.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:21:22 -0800 (PST)
Date: Wed, 16 Dec 2026 10:21:12 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Antonino Maniscalco <antomani103@gmail.com>,
 Sharat Masetty <smasetty@codeaurora.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, tingwei.zhang@oss.qualcomm.com,
 stable@vger.kernel.org
Subject: Re: [PATCH v2 5/6] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
Message-ID: <ayH1mHYTE0CXrmJ6@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-5-c54133fdf882@oss.qualcomm.com>
 <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <155ec48e-0b6a-498e-ae7e-5740910767fb@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=JJWuIMKb c=1 sm=1 tr=0 ts=6b21f5a4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pkDwUD0b_EcSOFUrwfwA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: tLkV13j_8O4HJrYXFRWEPTeCUtesXH8u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfX5hl0xJI7m67E
 XupRvgv1QoABs8JSWgsucu1CHFUHEeQ3AJQ0hWujmQpedFaZUWq+gYgOFMueUGy7Z5IzNenvXdU
 V85LlMgU+wqtd05v7ck9xkLSrONzTiLo0wI2spj72PwUxppgvZWuZKfEjFJlUUvd3B8jmVbz0BV
 WC2u3UwDmT9fBiWpz9EojQuRCjgS58h59hzPAG2m0Vz96qSAqCTjORcysgYyQjfkM4bwxqWQ0za
 pmZTbWH/x52CtWLgG9SkDUfillpoj0332b0Nkc9snb7mc/2TLk2s/42J7OPPFgFDEhQJydncq/F
 PREh5jJKxnHZSPVoRg+7IYNZnt0R3EILaXWTFXDb5fnOHpGHfdPzy9+ZnmWHZZ5UpW4jFmzAD8O
 pmhgnCUzog16J/reAVNB3fWksGbaJrwa3F886cOnmwktfnOTqWfnRGYKbHlc5MsjeNhSO+0c7Yq
 FFqMEBnRnLjNwHb4yiA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOSBTYWx0ZWRfXzGGejcI6tB+Y
 AmCZp2H8IDTM/ylntmPQ16wfpyMFMI0BWESWolrou1V7TMqhIfU7cFB8uzBC5s8GXTQLNzL84by
 A3qzx49UQYzzg8AmyEtc/tFJlAHC0Vs=
X-Proofpoint-GUID: tLkV13j_8O4HJrYXFRWEPTeCUtesXH8u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 bulkscore=0 clxscore=1015 impostorscore=0
 suspectscore=0 phishscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160009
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

On Tue, Dec 15, 2026 at 01:17:07PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > On a7xx/a8xx a6xx_gmu_resume() warm boots the GMU when
> > CX_MISC_TCM_RET_CNTL reads back 1. The flag survives a GPU unbind/bind
> > as long as CX stays powered, but a warm boot skips a6xx_gmu_fw_load()
> > while the icache/dcache/dummy buffers of the new instance are empty, so
> > the first GPU open after a rebind fails:
> > 
> >   *ERROR* GMU firmware initialization timed out
> >   *ERROR* Couldn't power up the GPU: -110
> > 
> > Clear CX_MISC_TCM_RET_CNTL when the GMU is destroyed, so that the next
> > instance starts with a cold boot like after power-on.
> > 
> > Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 16 ++++++++++++++++
> >  1 file changed, 16 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > index 48f61b62b58a..90d4bd72f9ad 100644
> > --- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > +++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
> > @@ -2182,6 +2182,22 @@ static void a6xx_gmu_destroy(struct a6xx_gpu *a6xx_gpu)
> >  
> >  	mutex_unlock(&gmu->lock);
> >  
> > +	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a8xx(adreno_gpu)) {
> > +		int ret = pm_runtime_resume_and_get(gmu->dev);
> > +
> > +		if (!ret) {
> > +			ret = clk_bulk_prepare_enable(gmu->nr_clocks, gmu->clocks);
> > +			if (!ret) {
> > +				a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 0);
> 
> This differs between gens:
> 
>         /* Turn on TCM (Tightly Coupled Memory) retention */
>         if (adreno_is_a7xx(adreno_gpu))
>                 a6xx_cx_misc_write(a6xx_gpu, REG_A7XX_CX_MISC_TCM_RET_CNTL, 1);
>         else if (!adreno_is_a8xx(adreno_gpu))
>                 gmu_write(gmu, REG_A6XX_GMU_GENERAL_7, 1);

Ack, will fix.

Thanks,
Yuanjie


> 
> Konrad
