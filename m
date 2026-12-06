Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C16606A31F
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 10:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eR13pCcl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00DE110E3CB;
	Sun,  6 Dec 2026 10:10:37 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 064F910E4F5
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 10:10:26 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B66aSwh2202048
 for <dri-devel@lists.freedesktop.org>; Sun, 6 Dec 2026 10:10:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=cPhl35MOwxYvA1RQlbaeZX9k
 SWdm/YmfILaFCLxHtNE=; b=cPt9pshRAlNkWwVoD3q/OqPp+COat5+1yrrlqQLU
 X/XW5UkFBbuQLt8OVXzHFCrWmlVu2Ynyr3SF4T4BF+NfWlXVFiGEasrBUCC1kFpV
 hVzN0FCoL9XoyfiTD9t/pHexxA5jSOUL+Clvlt7C0titQSxygaOlQLA+uj50n4Xa
 PbxMTkyFFeE2bpYyZ8FTIXOHdOvHdPnbl1g1W1aXBA9T1liihdbM5jRZyd9von2r
 PNlRPw/nELaQfYJOa+p7245jI80jJKulRJTPlIvZBmhm3kcdIgcY6vYaQ1Kv4loF
 OD6tNc1l6zYe4CBF33YGu/daFyY8/sBZ+4Kmq323FwOR/g==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk894-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 10:10:25 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2373e9b4so264303885a.1
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 02:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796551824; x=1797156624;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
 b=eR13pCcl3j5lcgHHP9htaYmbs6SJWdUNjxgECnrP+VutOf6sIuVuCQnsWqrALXLXqn
 TiD9Axy8a7snZo5JyDQPrFtA+sJK4ZT2RMq1/NN+U9nuFsRRKa45k+/GghMh47rBgSDh
 RDtHo/S48pEsEzhXU3uC6kBn1z32mWLc1VYN4nXwgt40sx7SeJ0w85qB0PhUfseKKN7T
 KgB3IsQteBkeqNVS7OLB5SOayK8m7mvbagIDYjsNYqUW/l+/lC2IKnC6iCLEYJTEPM/v
 VattRSiEGB1+xFeItwC05tH5smFJOunJUIfClBH1Olb4EO4kojhS+Ej+hi+8BIyJFc8j
 f/Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796551824; x=1797156624;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
 b=LHpmg1/eMbTFvN3DrRQmYlHVvO0yqoBvl1TVROcMTBnp+cWyOJZ1NGlaGRiThfrncj
 VtrweDexWFEquKDGZ2Xr4Pgyq1fatw8orxZKpnny7u9esgXixHMzJgmgLPK0I9/sNTCM
 /dccxPlYTUMjrn4hnOQSqHWG9Azes2gWZ6GXvKLPttHgJdO2KA4QiCcNxboNmgayAZGR
 73vBPrBvxExB4bqhlYYkexlzWVJuZrTAN+NhnVmILA+Qau/+DgRpjMhw5sL2G7MGYRQX
 0wAx3A5VDE3BuppohcEp11CMbWYEDvHfqPg50PsZ02twNTkDts5PlGcbd6H30eCFDIpZ
 MYIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFTrnwF62/7Vc4+GEPu5x83VjXVpxB1xXmyoF3QREMk6CpA2xZkQhZU3VXjSbln7IJGKBB4YVuEmCY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8cHHetqskeLWXnrfhZPgNAbfCXXF9S1kmDH+RVMW2tQ73fLBcC
 WjvfMZtt8FnS98pf1nbOKabtDa+OctsLDOn47R3NULVUw3qPHPxyxlzqENrmJyN76Gl8LHWqlj/
 ZaEc7yk4iiDbS1tT4zbeQoQh5V8IfIil2QV3Hqv0OBMloWCOx66Np56SxXA1xc+PoGOZweUY=
X-Gm-Gg: AZFdTZedU7LdGp+7+UrLJHZMT7ccdVlMDjN7VyGsoTLxc55YyCd1PAPU70Eadz17Brt
 4KUzBSqRmjhecbKifmam3w0bG9Zir+qSOY7uXDX8eg0jKCaHYi5b5ilwFzI6xwogW3+6X7hNcyw
 5ktv0dybt3PlMkd/nCAfv5bWxHUOQpA4lYNlPKJ6T8ZbP+D4b4hTm4wZg5BpQzM8mdWQvypnmZk
 6CvMjx+Qcdr/l+6VlxpmyXnF8/P7IHRalYcJYxHhi3cCPSgQNrkFg4ELgNs+mx+H2CSYRuHrQ3K
 eLrgKJ1aaRTsHC0vu/6Ta5sg6Ihg18fhSQCzEoxTwQl9vmGHJTvnSoSFkaETY5A7/cpbbsttleG
 bW0X3YwkH+M0DjV2KkIA4sAnuQOW++hPtDM9t5QS/4S8QkMdXqjS8rZwob/lVPeaLsVRhxAmI2K
 WG8VZGaeerDXFBdzPHRqqpHf/e06I+CGns1Q3jxBaVXl0wEZar8Xtc8RrGounA
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id
 af79cd13be357-94a827da5a0mr1101358885a.34.1796551824376; 
 Sun, 06 Dec 2026 02:10:24 -0800 (PST)
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id
 af79cd13be357-94a827da5a0mr1101357685a.34.1796551823958; 
 Sun, 06 Dec 2026 02:10:23 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c391b01c3dsm1043042e87.36.2026.12.06.02.10.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 02:10:22 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Kuogee Hsieh <quic_khsieh@quicinc.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
 Mahadevan P <mahadevan.p@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
Message-ID: <km7wcono2bzc5r5o374pjq3nbyyhykt3vkbltfnnx54uxwnhaw@mkbjszmddbey>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX7kKjJz8Z+qmg
 APGxrfA9wfmUIPuwHdVLJ1JjHVDX3g3lj/r85e4Hc8UvaPhPlUyBtMVkvq4uynAJP7FF7YWk0Al
 VOLB8hbM1ls/PBGSOUXeGAPpvjYSuzM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX3ZEYKbjgH7vI
 CYf6vAfnfEgMrYYnK+8rX350RvZYXUTecBjhHvoPP+hnEZsQn9EBHd3XaJLXyyMZf0RLf38jxlj
 HEoA7H3uRnDSoy26Xs3ulxEpqCcAQ7Hu5hAVP9pHbYfNxzuHVf0Y3oVRAl3iPyco/kmImdhMv4N
 SMIcJR9f18JKm/IsKoxgNLFGbmKrmS9OyEiY7BLMXBDTj4On3GmdGDrQAwBaXDEZnmc22sMl9EB
 oBc2PVxYKJRQY01iaquGKOqAc8dWPBIyo/Rku2R6x4uLVE3HUrq22hlT45Dq8M2e2zZ/L1sDlbk
 38va2mccMP6krPSDDnDCqzoCcmcgwrt5kyfsu6c8tk0QOlPsKZJpayvGQVKnepybAB2cmUL8EXA
 cYbDAO4I4bGhjlJrbEnB0LasoxR2VV5ZmtO1kTFTTv7KazaooRPX1c+4DIBOUGUtWIjwgwymp2Q
 S516NxvrqleLwcmE+xQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153491 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=q1PPgigc7BF8OTyXO64A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 9JLFROaFxSkB94aOtwdZP7Asv1fEo-jd
X-Proofpoint-GUID: 9JLFROaFxSkB94aOtwdZP7Asv1fEo-jd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033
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

On Thu, Dec 03, 2026 at 04:06:17PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add Mobile Display Subsystem (MDSS) support for the Nord
> platform.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
