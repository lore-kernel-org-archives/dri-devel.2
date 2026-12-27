Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 398D2606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 03:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D6MVafEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kaXGf2CE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7157D10E0BA;
	Sun, 27 Dec 2026 03:19:34 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DC7310E0BA
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 03:19:22 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BR2CK9O1820387
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 03:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=ro0CAiWcptKYRi6F4xtUD3b6
 uA4YZfrnOBbKrv/Z14U=; b=D6MVafEkp3yye4mb+gkxoJhXjoUUtHRob5BVImIO
 FTrv4O3JFIK05b5t8q3FMGTLZpDb1V/NTLfZMShdGt9i8izPnBwhyhmNoyX3B4iP
 2EjqfTHpr3nhIGBJKbUu0vYGZMH9JlN4VHThmSp/xEdR4i7hWrcgG4gMk0Maci0V
 b/wp4zzZFivIESndxsYzBUiyZxMZuzqJKwX9HQignKLHin/5vuEW8DTq3bV0jMdH
 e7kOHW3X4OQFWXoAnP8Hen5KZs69BgyIUrlkbVfcszoW9nnoRSZagbR/nDL9isnq
 bWc5GL2EsgDC1c6kxL9vc/8SKuu+nhoa+77WUbOyCXBKAg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6bfhq3w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 03:19:21 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-9264e2269easo64124726d6.0
 for <dri-devel@lists.freedesktop.org>; Sat, 26 Dec 2026 19:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798341561; x=1798946361;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ro0CAiWcptKYRi6F4xtUD3b6uA4YZfrnOBbKrv/Z14U=;
 b=kaXGf2CESNIFnspAgm34341RWGch0fWNVQaYSTVHmtTH/7uPT/QYsMi/OYAC85iUjH
 sN7QVe0UXkiTM3/wEzoLs7CCRs4VLLMR60ru4qD18pXqieAlMJEUxyH3KwZ2Krz2Thn+
 tGRpFX5BxPz9o0nEHDIUxSmfH9RUv39NR9doSQWwgImfPLSl1c735+KBE6wttPE+OWwI
 4c5TodKEG6a/OqNPhMV27DyMJet9ra/s1A3PM99RFCtBIyhoyCNHdEIBA79BWDZ8MTt4
 XidyFzsBUc31jklAq2rEkvnAheJvUS8hGyHqM73D7qlNmCOmxD8wmdKvauyUPwv4rimw
 /azQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798341561; x=1798946361;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ro0CAiWcptKYRi6F4xtUD3b6uA4YZfrnOBbKrv/Z14U=;
 b=vy0/AGjEpQWHtVGtNxLl2j+EPtEbqWRTuJ9nJYCxpXOpu0CVWrRQd3y6avr3F49wIJ
 2E+c3oET+BM+V37IWlXqC7PCOJZ16Hy/SU9R8OjEl4dxCQeNN4ayXNVChuguSN8tjoF3
 0X76fUD3fv6ZvVn0PViN7HemyFA0Qe3V/27n35ryMpuypOGj8rRj3DPfh/1UR3iI+WyT
 +uWYRxgWbcVHB4UftFeZV0P6u3YQGQZThqUlNZVQnu2nBlazPFhV80PCy8BJv4w3erU8
 yKqeTWMNFn/VGkU0rVA9LzC3AtVh6KFSJBaeGqe0dgOm1lBWYAE6xwqawMg5R5VI9N5j
 6Q+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEXjSmSHexH/XDpvMmPCUmJTbBtixYngu+XW86jm7KOj5XrFRa36EZrWXhai5mpgThQdTrQFCoIBY4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEA/chxfSsSWlkchlc/zu/flYOVXRG+9LYWwacaIQXVCeMN3kVC
 RMkOMmjdi1NpKfmAaTQhIl/Hh+Anq7hBzwI7T0amlazSPop9Gpc4gy2pIjc2+tDIVX0wY2jqFtt
 VNX+seljlN4fTdutJenZnhAwbqZpJQRHo7Jt1dC/audnUtzrt+IGvDo22KdgUcQhLvZ+fG+4=
X-Gm-Gg: AZFdTZfF9eZy0W/Y1z/x+Wdy1tch7C6SnoNtlUDJpBCvW/DPlMoVyE3dt05h0aEacYa
 4sU7LSvVUFRj7PuOG++PmQC2TouwF4nm6/f+tDoehw0HMrx9ZMipACbR6XTjBQiyAEKiDQ4YERP
 SUHmYMM00m08hITm9YwUYWDpxqs4wvPoQRGkNK0l/M4E8vgCUG1cSNNQorm5BX1HEEmIdYo08xk
 ulCVS8r055aoHY1i0wJY/l26m/aYRNJAtHNe5mkCIgO+almj0R88P584fGIoLFGI9kD0yahzXdA
 iIcqxQMYoyBgh4CDitRtQxWpJRO7vfHKpnDuacqQaJCz5j5S36XnsB6iEO/p8UifKhVMSalr5la
 YRxp67kdjd2jRMgoihjvafE0PyLaawScjuMWP/LkMisRxqexk4o8VF3xhN7V9gsuJ9gMoHi1+M0
 Am89fMBtrI86eBWvQqsgHD+sMGnhmRdJMXzPQO508eSZbv4pUh33AcWJCza1C47Sp15Aj+MHt3
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id
 6a1803df08f44-9249fc97e40mr286048766d6.21.1798341560783; 
 Sat, 26 Dec 2026 19:19:20 -0800 (PST)
X-Received: by 2002:ad4:5f4c:0:b0:924:9f1e:1438 with SMTP id
 6a1803df08f44-9249fc97e40mr286048456d6.21.1798341560324; 
 Sat, 26 Dec 2026 19:19:20 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5d8632fb1sm1582989e87.32.2026.12.26.19.19.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 19:19:18 -0800 (PST)
Date: Sun, 27 Dec 2026 05:19:14 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Bin Kong <0x200kb@gmail.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 freedreno@lists.freedesktop.org, Abhinav Kumar <abhinav.kumar@linux.dev>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, Sean Paul <sean@poorly.run>,
 stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/mdp4: Enable MDP4 clocks in mdp4_irq_postinstall()
Message-ID: <ejkg2b3kk455lr7akybrd2iu6skotwxffb2atmalqsnyqmfxi6@jcu5hkmkyeqa>
References: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261227-lumia-12-mdp4-irq-postinstall-v1-1-934daf634b34@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAxMiBTYWx0ZWRfX9sn0ZnVeez2x
 w832YJ0+9lHe8RXmTCuKZ3vL95g3zioHCOE6E6W5P7dMZOlTwq/lMp3F7vqy76sW4gNiW3I6zA0
 6GXhXbcEvJX42BMWvkYycT/824lSBOj4hUcbo1uaS+6GyUcBFgmoZN99D7mRkZjEl0VESL1YapP
 +QJnI7L8AmlFCdbiBnuXKAZJ2vjvmgL4U0W0i08nt48vk447K0+orDpgiu0dSYNvAceO43k0w3F
 aGQ/s1VWC7HvQvaXMdj6CG86Km2dtEh+IZ7zT0LP7zfc4TNyrYyefki5q05yxJ3yOjff5oswNoU
 TxkClPLzO9SE43M47yMM5G6gL+fsWmax+tB9JiLQ1PlTZAzgo8OO3R7L3lePE1c1OS/ubTosAcL
 IEQAdfzaex3FZFJ8/okDDf89ww0dV2tdv6+nuwg0FeZrfgTELIj0TTz2K2ze8ZOpbBCf7lSMBPP
 5eMrQzhEfcmNQt9UEeg==
X-Authority-Analysis: v=2.4 cv=YYUodARf c=1 sm=1 tr=0 ts=6b3083b9 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=T8Tc7iaHzYw3JNKPOREA:9 a=CjuIK1q_8ugA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: TkkBL4HV5DHj3oD4IZZZRdgHH_fPBfqX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAxMiBTYWx0ZWRfXwsRGrsdFPmZa
 VJQlopWLZOlAme8vGUiIjP8oJQx993IPRNlvItqLYvy92o4T7RVb9QIpXmsfGFJGG3Hu5mMz0Pa
 dm+zX74NCDqhDK4CWpeP92R+1VnHAwU=
X-Proofpoint-ORIG-GUID: TkkBL4HV5DHj3oD4IZZZRdgHH_fPBfqX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 adultscore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270012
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

On Sun, Dec 27, 2026 at 02:11:41AM +0800, Bin Kong wrote:
> mdp4_irq_preinstall() and mdp4_irq_uninstall() bracket their MDP4
> interrupt register writes with mdp4_enable() and mdp4_disable(), and
> mdp5_irq_postinstall() similarly wraps mdp_irq_register() with runtime
> PM. However, mdp4_irq_postinstall() calls mdp_irq_register() without
> enabling MDP4 clocks, causing mdp4_set_irqmask() to write
> REG_MDP4_INTR_CLEAR and REG_MDP4_INTR_ENABLE while MDP4 clocks are off
> during msm_irq_install().
> 
> Bracket mdp_irq_register() with mdp4_enable() and mdp4_disable() in
> mdp4_irq_postinstall().
> 
> Tested on Nokia Lumia 1020 (MSM8960 MDP4).
> 
> Fixes: aa80a4a5190e ("drm/msm: kexec fixes")

Please correct the Fixes trailer as suggested by Sashiko. You might want
to tune your AI to look for the actual patch introducing the change.

> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Kong <0x200kb@gmail.com>
> ---
> Base: linux-next (next-20261221)
> 
> Tool disclosure: an AI coding assistant assisted with auditing MDP4
> clocked register accesses during IRQ installation and drafting this
> patch; verified on real MSM8960 MDP4 hardware (Nokia Lumia 1020 RM-875)
> running Linux 6.12 and rebased onto linux-next (next-20261221).
> ---
>  drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> index ddcdd5e87..35dcc31d2 100644
> --- a/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> +++ b/drivers/gpu/drm/msm/disp/mdp4/mdp4_irq.c
> @@ -51,7 +51,9 @@ int mdp4_irq_postinstall(struct msm_kms *kms)
>  	error_handler->irqmask = MDP4_IRQ_PRIMARY_INTF_UDERRUN |
>  			MDP4_IRQ_EXTERNAL_INTF_UDERRUN;
>  
> +	mdp4_enable(mdp4_kms);
>  	mdp_irq_register(mdp_kms, error_handler);
> +	mdp4_disable(mdp4_kms);
>  
>  	return 0;
>  }
> 
> ---
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> change-id: 20261227-lumia-12-mdp4-irq-postinstall-cee1b9b14413
> 
> Best regards,
> --  
> Bin Kong <0x200kb@gmail.com>
> 

-- 
With best wishes
Dmitry
