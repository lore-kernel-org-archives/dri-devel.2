Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ABA606A32C
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 02:16:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkqsA7OU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IVbvUb45
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8E82F112437;
	Wed, 16 Dec 2026 02:16:09 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 261F8112437
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:15:58 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG1b3QM977981
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:15:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=Ke34CG32U3YkrK6BSd/w63ZZ
 MzdeCU4y3s2//svT5g8=; b=CkqsA7OUy6rl4DJyEmNWS+MZtphJtIQR98rORPIY
 NihHcnQlnQojcsqN1npsFxRRLq4YxB6DO5mVmslPQjHU66x0N2nUexkjZtRcDk2k
 9PXaH3/MreCTKvCvsvlPDm6hxSCFZYMEKmKu1bFqnX35JqZ0HR2PL1A7puz2cRne
 ZMVqCtVZCH2sS85b7mxjdZu4A+XzOy8ulEH3ZipW11MTnZX634uGjl/1MwrNp0X5
 TOHU5hVoZT50Q2UCNPS8LdxVcvWsC5+5Jq4OqeoNE/WpJuVRtRr0QzeJwbv24phR
 rRKSSHAvRF5i+Lz00i9eXG7ysfFrbdtTgTZMW29iPiiM+A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn519kc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 02:15:57 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso1918549eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 18:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797387357; x=1797992157;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
 b=IVbvUb45PnwgX8zD0WmC4UROX3siPA/atsntL45staS3w2kNizbSGoWItX+d6NM/Xn
 fJNtjGQJ+Z4/tBb6wKVudJIocynIX8AUqfQ1KXByuJhparKd1w5Xs2Ve3lW9/7Z3AS3/
 6V1So+zlXMKLY3VrJ4IBGq27AadYdLf+xKDbg5Yg1fZvjuPU2cmCMH23i6N6yJscVCpZ
 ldVVksNz1XPQ/q7SfgXYiz/mZ0jM3nIufOA4mD0xk1Y5MGW5iGzOqLRb0NlilYan0Trp
 tklqeLefqannknSjnlDoJa17UFeXFCfexcwOeCpiM/pLDlQfnp2GvfZ7krdpDWFAHUFw
 s6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797387357; x=1797992157;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ke34CG32U3YkrK6BSd/w63ZZMzdeCU4y3s2//svT5g8=;
 b=hS6ihOluhSuetVWbYfrNCVMUgeFwep3i8fOrr5L0MCTvSY9V4tl4guYTBsx0BW9VtF
 UCl1lw0fNtJH0IIkXj6Utn6qc9W+g77+LlbLYLpzJzdVTPAxCs8uiKFJKMp0v33eWaEO
 6E/COPE9h4/MGB6hEj9sEcUfSlpE+Fbr7xJO6xx0eWc6Mi7QRqJBtfXwqtMud1y0J+qS
 EIFUwEvwleRM5SDxUylEnKkipN2nryIOfZX89jHv9WB9Ba3sY1cScDKwcZqqPHNUkQRz
 sQptTW0q7Y3JLdLIsX+ekyFU6UrtfiBoLlILygc12wQHKBKnxWg0eRvJk8o5D5iOv++Y
 mO8A==
X-Forwarded-Encrypted: i=1;
 AL+hErFjjmFKdVcQ8xcK9qrT1owsLpJng+F3EUcQ2d8m6uTMc2Bhwd0ovgyQBkgGdfhRW3A9Ja5pJkuUSbg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEr+asWdN6FNx9374YYqIojdtV5mAhOCnGCxSo1Nrns16j56fyG
 +PI3MFfBQrgnRImRSQimGdW+939NAyz1HBv82N4wmNqjHSCSImBAE30hne0iyV+wx4ZcaqlM2l4
 oe19zGXyfFOBqqhJzBUl/2s3BYJfHtzLWKadMBdPDtpLSdH9wF0nJ8RwLjoX8aEgwQ/QUtK4=
X-Gm-Gg: AZFdTZe/WaJuEMrkRyaB7J++yvrRTUrLtqwcLX+m1xIjYPM2JTqH8DIm1YZTAiFOyjr
 +FIK7K9faCkA9AtahreRKqoMXX4VLk+K5bptbytouf2OG2oHxoXmdSLn0wf/S4qf5x6R53uF1lj
 swENC5oX6s08BtHyw6oH4EA6Q1L2GPT6pqX6aC7LJthbpH3NDTwJCjGta4cXczCfUfj4yH7cORN
 SNCMtO4R4qqiTVXptRbI+46gG2lBlUzHplrWiHvz8aN/M6aOXlQjAABDdGq+z7lny16H93fYZ+X
 7MfZFNNybJZ5RLuxo0kaOBdMbTuvN/eBFDumSFi6bu0PxX3khUja6qZZUDZrthdyCEM33qDieZ9
 OB46p12jl0SzqdtaixKhfLA+7GY99307kpQCiYwg3aqyXOG6xztGZBekIZWygs6WIN2ytXtG48w
 4PPG3+R4X6jgxh9wP8RjKh/No1dHE2EAz4rJ/0b7+Y
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id
 5a478bee46e88-38a542d93c5mr1946839eec.18.1797387356702; 
 Tue, 15 Dec 2026 18:15:56 -0800 (PST)
X-Received: by 2002:a05:7300:3241:b0:386:b745:ac60 with SMTP id
 5a478bee46e88-38a542d93c5mr1946804eec.18.1797387356150; 
 Tue, 15 Dec 2026 18:15:56 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419cb72dsm9553729eec.8.2026.12.15.18.15.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 18:15:55 -0800 (PST)
Date: Wed, 16 Dec 2026 10:15:46 +0800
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
Subject: Re: [PATCH v2 1/6] drm/msm/dp: don't depopulate the eDP AUX bus on
 component unbind
Message-ID: <ayH0UjF0h9s9hcIE@YUANJIEY2.ap.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
 <20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com>
 <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7c6305d0-9018-43d4-a290-e81ca944352b@oss.qualcomm.com>
X-Proofpoint-GUID: bp1KYBwU9KmMIuLCOZek8n7ZJu8x3qZh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX86MC1AtdEJMw
 MXVHhMTn4smAHH+iXIe9AtqYZovpL+/0eOu7R8r2FgIcmJ0feg8GwcXv+FGwuJFbK157xMNB3Nl
 wfJyRZSk+se8kglzoZp/vUTzWrhlNkQ=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b21f45d cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=TmGwjh5yp3_QmprumyYA:9
 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwOCBTYWx0ZWRfX0lJ2cbAj8LPl
 1l3uRbtIJBo3AC3Jl3qknTBCbtZgziNOtOVFh3ixtpl3+F1e+uWxWb0UPgAX98lOmn0gb+RC3it
 /XzfpGc81x3UEMKOji9UwJAF22QjfoTmTiZlMV0ZcZpPfnnlbNjId53MxwNClOJ+ErAKcAj6isE
 bDAS32DuukfnYAFxotY+UtUvE5azvebgHVZyXBPnOJ8uvG22a/ZAdpkBO4SeVV5j6+VLHVcs5Mz
 tWQF858EHsMjzyTLNREDYjqtUVLn+IwwWp3xMf1LIfGluMQaskUMpb1DxqeV0Os015m/1OY+xFz
 ucU6GNq/SGFW/Ty805huWgtNbhaIiuzfx4P0rU35JHQXqdnwyagDNTJTHxpcBiK4QWddEa3pOJF
 ddd0t2fdZWECW6Bmq95Rugd7BBG9M1vTDVoHwGNu/MkMpKKFPk/Ad09eUXiinQ9eGbA9XW2dml0
 NIsbVlvFo1YRFSDkQiQ==
X-Proofpoint-ORIG-GUID: bp1KYBwU9KmMIuLCOZek8n7ZJu8x3qZh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160008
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

On Tue, Dec 15, 2026 at 01:05:55PM +0100, Konrad Dybcio wrote:
> On 12/15/26 9:19 AM, Yuanjie Yang wrote:
> > Since commit e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to
> > eDP probe()") the eDP AUX bus is populated at probe time with
> > devm_of_dp_aux_populate_bus(), but msm_dp_display_unbind() still
> > depopulates it. This frees the panel while dp->next_bridge keeps
> > pointing at it, and the first connector probe after a rebind crashes:
> > 
> >   Unable to handle kernel paging request at virtual address
> >   0000000800000000
> >   Workqueue: events output_poll_execute
> >    panel_edp_get_modes+0x1b8/0x480 [panel_edp]
> > 
> > Drop the depopulate and leave it to the devm action registered at probe
> > time.
> > 
> > Fixes: e2969ee30252 ("drm/msm/dp: move of_dp_aux_populate_bus() to eDP probe()")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> >  drivers/gpu/drm/msm/dp/dp_display.c | 2 --
> >  1 file changed, 2 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> > index 3493cffb989a..bcbcb1aa013f 100644
> > --- a/drivers/gpu/drm/msm/dp/dp_display.c
> > +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> > @@ -239,8 +239,6 @@ static void msm_dp_display_unbind(struct device *dev, struct device *master,
> >  	struct msm_dp_display_private *dp = dev_get_dp_display_private(dev);
> >  	struct msm_drm_private *priv = msm_drm_get_priv(master);
> >  
> > -	of_dp_aux_depopulate_bus(dp->aux);
> 
> Sashiko has major concerns:
> 
> https://sashiko.dev/#/patchset/20261215-dpu_unbind_rebind_display-v2-1-c54133fdf882@oss.qualcomm.com

I confirm this is a issue, can reproduce when rmmod this module, will
add fix patch in next series.

Thanks,
Yuanjie

> Konrad
