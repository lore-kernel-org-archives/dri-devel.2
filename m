Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 795A3606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kGyJaXEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VAjSzUMq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E119510E8EA;
	Sun,  6 Dec 2026 10:38:39 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7ED2A10E8EA
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:38:28 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AKsnI2657549
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=06oQr/e/56dv0xxJKEPN3m8p
 UbFt6LEW2r3uwpEdsvw=; b=kGyJaXEQVxQkq/Dh/GAi6PeJCyl4QblZJkDGoC//
 WNzfqpNT6kZ187W7fD/rR5JxC/aY+AKz8RLEVxu0Yh6cxup70unPKxmFUtzaBt3J
 C1VqQGQSrO8J5uuM5aKaehpX1ZnK0DnVDL5/Uxy+5bDQrahh3/imZP6usVoaRrjV
 IsEYHExuYiCyvQlrv23gMmqERhj6E/ps7j3rZydpIYOaFZiaVWbAbxlhC/Nx2vCV
 6ZkITZThsTxNPYI0+pUZb9F8n5PhaFopwvekE6mScbm1ByiokPZK63Bpdb3FpfUt
 UalA1V/mGpcDnnk1ddgV9KhPilUWZKJqDjlsmgWX1UCNuQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk9nb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:38:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-947a607ec40so240813285a.3
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796553507; x=1797158307;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
 b=VAjSzUMq5neV7gN9wjij+Pxa+yUJ6OuAEYurn2K2JVkXCgrPyz1JM8FT4Rs+LvutME
 qSg8Ly4y5n18PbINAJp8OlkI/zIB6Umlj6ppM65S6dguG3VSmYpi9Jz/wgPbg3YAsnGp
 5mGCN0KvNWlI20lnuJ2VSS5T8HsuW9K4NdPSwGXy1nHpLd9uggYyCYXJf9cyz6OwDuU0
 XFv5JHTcTTL5ndoqy31UiHVsrIzFdKaG9K7iXqlKb7nJQ/Sj/e9gYMQteOk2jHWdSeY/
 Gk24FGiTKLLdmrW+E4ZhKWBK5VZvVgfJ+DlYe0h4J18DyS4co/jB4jAU/7iPEczsPg5C
 MCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796553507; x=1797158307;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
 b=lpt2Tg6czyZlUedAkSUSnJ75g3oUwnScS0OdE44g3B8Yhb9bpTjgBCNxkoBfohQKIK
 AThisAEmeuakO9SJuGBJnrBtrQWDwF7U6ADGRHlcrVjVshDsCEGijNQD3wffIcegqH3y
 D0ykiestgcGsy+TRl5kyb7G5YiwLLOIEPyccwQ8oRQ/VK2ntAOZi1zraOpQ60aMtOR0L
 z1DrL2ME+vZfF/SElaUZUsH6vxLQy21nnOOZAPPfZDuTREDb8kjrANSqUYeIAaYB7WwL
 Q9hdV65jELk5TMIm98fLoh5XfWaAKb7BD48n8S5u5WDLO97BrU4SkZtrXs+TaeETB0b5
 JKMQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGdOZU9+UGNRg39nA3qd/KIUMvRWHaoiHYCvHdAVmL+ft3YufdV0UbeG49AY/VALNTurA2ypj+RPww=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8SDhbyHSY2ZFFM/1eiR04k3K6vXgOyAVAA01xJpsD8tRjPA3oI
 sNgf0Xx7nNA1EA7g+FqmRLGoOtCNI+JfPbvfD24xeKzUDd/bGcLb5BHLpLpNlDWFY2zYkF6dSIS
 Z1Jur0ZS0pzHL/5pRmsYquqLAUzPJVh+6cYpczu6wC/W3Whrm9KpeolprRDB1SLAKh42OAug=
X-Gm-Gg: AZFdTZdWcvnEKEppxR3qCVb4flEOYR0OAxwuZM47mJpv62flNfToSmxK57LBoCjAwjh
 nHIf1/0lBdWzc7Wv5pDxhAhdy5WOwRfFw574jcVgdKCIdl1r2sYDYMJ9ik9nrewW975w/rK9w4T
 QJM7sU6k8SvlfIxRVkov7RuovjXu8GgsD5q5ZnWO6tf22R+KiHJFFZ3xOLPu1AVqzze6GUUnvhW
 5Ug1HEKS7UILV9EAD1wrgSPl5lyL2rF/C8/ZwBnr9k4ywUtKnB95eHi4v6+0QXyG8txB049M4on
 oSBXrVVxRfZz4Wbi5pDLyYF38JVgWqOAw0UTml2SkyO2vg7us0JVEuoOMj9qhsfENAxM+Eiu4XE
 lwQxn1X0aSR3n5hoPcqPURORCVleH92RbgcVBkcqJmGFbCA5F1a6smXsOF/ACPBl9F4Sm//yE43
 ALqaFvK6bHTCjvNC51PT0fPSq7YoKpPfSHeWtBv+NaYGH12dvBEn4XJjr/0oWD
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id
 af79cd13be357-94a8268864emr1072215985a.5.1796553506788; 
 Sun, 06 Dec 2026 02:38:26 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id
 af79cd13be357-94a8268864emr1072213285a.5.1796553506277; 
 Sun, 06 Dec 2026 02:38:26 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c384a721f4sm2205514e87.37.2026.12.06.02.38.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:38:25 -0800 (PST)
Date: Sun, 6 Dec 2026 12:38:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Abhinav Kumar <quic_abhinavk@quicinc.com>
Subject: Re: [PATCH v9 02/29] drm/msm/dp: add support to send ACT packets for
 MST
Message-ID: <4fwzyimpuiwtkq73tfnta5g75ny4c4s654cz3eusbt4edosuog@64lnjtsmxsp3>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
 <20261119-msm-dp-mst-v9-2-ca61be4edfc3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261119-msm-dp-mst-v9-2-ca61be4edfc3@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX0wJ6SGF+p5Pw
 pKoKgafA2F0oR2tYFjmRfaSLaMSRzvrPhk12AwLbmw0syEyFXAL48FKTwZEcjhHbNDVGyZdtdvp
 AzpQFqmNmtAYxUSCIKJjrkcOUMxBS84=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX3U+Epi91hGKT
 0BTP2BctxBGwriUTlZ5famtvHtvUJTUav7eVR8dwOfU4n7sqkx1RnBwx7qTMVX7sk19h5TPbZCG
 +/vC3EIu1SDt/uXGqQODpMCRqfjf2YDmLmLsaWe4bLwQmjC+hgFxQLZgakJg+aCxk5BnJY6Mbwm
 vtEV2y9T7qlK9m/g4GSeHxlMpnrf4IzNYdqFB+rv2mrImPaFJWa6N/KM55WkXzOyp0pPCVq+F5J
 faI2CT5m+wliobc2Kq26iVs++T3lfKB85AN3qAO981i0LFeISl3IBzYLiWYuNy5CJDFWOR4G1cH
 1uNdlzgtomcS/zOjANw1s+XvbBOIdIFSXhBWh9vNe/8ONhqwsjHGlVRbXjI3z/mxW61vMvXmD8W
 8pE20QZnVjVhVzP06NTHOpO6859YF8p3rRL4CpnF7GSnwWxNE8L18yfGgiuEYRs3fa8NBvKARuv
 fi25H9mrL/HeC5cGdeQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153b23 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=COk6AnOGAAAA:8
 a=EUspDBNiAAAA:8 a=CXPGfuEPe1jOflqu_poA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: c28AhsSgzsOqM0hj5Gh2WXqEigSbr2Ah
X-Proofpoint-GUID: c28AhsSgzsOqM0hj5Gh2WXqEigSbr2Ah
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035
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

On Thu, Nov 19, 2026 at 04:24:04PM +0800, Yongxing Mou wrote:
> From: Abhinav Kumar <quic_abhinavk@quicinc.com>
> 
> Whenever virtual channel slot allocation changes, the DP
> source must send the action control trigger sequence to notify
> the sink about the same. This would be applicable during the
> start and stop of the pixel stream. Add the infrastructure
> to be able to send ACT packets for the DP controller when
> operating in MST mode.
> 
> Add REG_DP_MST_ACT, the ACT trigger register used by this sequence.
> 
> Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_ctrl.c    | 50 +++++++++++++++++++++++++++++++++++--
>  drivers/gpu/drm/msm/dp/dp_ctrl.h    |  5 +++-
>  drivers/gpu/drm/msm/dp/dp_display.c |  3 ++-
>  drivers/gpu/drm/msm/dp/dp_display.h |  1 +
>  drivers/gpu/drm/msm/dp/dp_reg.h     |  1 +
>  5 files changed, 56 insertions(+), 4 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
