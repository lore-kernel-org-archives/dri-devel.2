Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B8B606A320
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 14:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QBHdIugW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Za9nf1rC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ECDEB11296F;
	Wed, 16 Dec 2026 14:41:46 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A413A11296F
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:41:35 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBaw0p102077
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=888WaJ19ZAjBxEOlrmv68HAx
 WlyMBfetx9+MCQ0yFgs=; b=QBHdIugW1DOa6sduhuZlxUT2EEeDjyGYlFBKsTQr
 eSuJPT2gra9hlaLWxWg4SjvLNtWo3t8l4M2mGHpFdsfQP4m49f/lgde0wOHrKKuK
 T8yzbrDD/KZ9R6fUBFNXZ02w31D5NGwxHcm7G9YidO6T9SYLBIwaNDp+Oeoq+m5n
 cZETpA3FhZUQVn3ntsOzJ3dRoyV2nugBlzBXT5iaVoUnf2Y/YlSAak7+2kiux9yY
 Q4L79PlEO4k1oUlV/ixFBTrqJXEm4zm64De9ZHN0fcNt7QFY0NTCKrODABJm/dKM
 9qsp7GtCulytSC9/uGiaQ8ohxRddEhFA4dwqEzFVBLNing==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrv4f-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 14:41:35 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-560292e4c75so39749801cf.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 06:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797432094; x=1798036894;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
 b=Za9nf1rCydz/GQvbFDr/8e/19VfgKCm3cGPMDZtfMrvZ13oDoH2yuQm/vOzJ9yuNid
 Vtxe/lRSDIu8Bta7s7s34GmRG/bMeYS4IxRmG3yov2EUhimgY86UU3hFYkjqmJ/noGED
 iKgZFIGAx+vrwwX+4siKy1RMqMXlbpEuPuB8xujAYSvUXqV1v65sPMGvrbWflbLA5fEQ
 ne6qC/bJhUfoR2rTqYJKwHTHUMTyyGrUuS3FHFn+OlyhuH5OLHKRcScnhzwZnG2Xo814
 zhsTAxIaZTcZ3UQZRUrKlFS1yjSFyoODUUDd3S/vm/d2e3c4pXvUaoN1Ss8i/JagMXxI
 i8yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797432094; x=1798036894;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
 b=U6ZCAGbEjJ6v3fNDBE7uZ1GRg0d2rja1nax8KcHgtO++zWQl6nIlt3733zlWcYAekc
 1y9hXDjgMbn92WxoKhiPgnc16DyVjT4SsJQyHvPv+LWQLPLFQ8UFEVuRRc8nzqJl0Zgw
 lhY/WMUVJ1J5zfa619cy2DMGqX/ivVzer9FpqRW95bpn/L/vmy5dgWx1SBEJ1LK5dl46
 dhJjcPMLno+EHjKVu/PBSdeaQCuc7Bq0DJlOyjmt4isIZQGPG6nO/UYQlrMPOrZDrDN9
 wKUn1sCk2puIRHuIS9x2F8gdg3aLtLfxWUwDNsfaU4+boJPsk4MQJCa82RvjFdIzruRO
 YzLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEa3XMOLzNynawORoAwPb021GRBB5ZF84Lgu77dkFQIvTdOHLficpMiV/GTCFzrrUCXrjBhZFuKMt0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzIh6kpsIUhL3i/9t58Qx6YGeh3rw9nE0OOI+RYBmr8URoN17Q
 vJt0vCmFso3Nszx56CevIm+NmqIykq/C5jQ5EWI2bgir4mrU4DjdpRjUmKPZQdl4WsnCznImADE
 aYvwn2fq1sRJOejeAyntsSgXJBfkvIVqHOrUo2rn3skqcLQ9gIhcZLre2b0a7fhB+6H2X6qc=
X-Gm-Gg: AZFdTZeCWDmp1WuRoFlg/K1OV2RPpAtv1kcoA9B10WLyPp7DADRNuHHVCr7JEICRyEK
 1RK2w0lFOD7BSteFlj9i9a8s3dezm3PHrKZjCX76/syBMDhbl5g3R8cGg5GmLF9yRjwrXmV3frg
 TlSFC/HDghrzom15/srdv+8Ig3XGtY+ioJDMPtSURL6IUocUmC1vRhviQ/Yapv3+Gw9BWxIot+n
 CI/Fllw8kiI4ioYqb8tDge0BU/DJBPuFOTg0WkeVmg2PI0a2xtu2Q+bRzEcbgs3tQMCNXJEhX01
 cHRXvzvOkirPGZENJEtutEpnK1zjnyt+IZvTvFz6tXPJo020zC2qm4gLzFdw7cw8jXj2EJmof5e
 muZ1a8qsrU359ZjrYSx/yowcMHLhq/IWfKTatkr9uCnWJg0EpBd1r3AQI54ldna1HKMGqVeGjOh
 GvH61uFOwLoH1cZCTZL3a2sszcfiU+xlXuIvoTi+55N5/GEV8sbcMmtGZg29Q2Uj+SCrwq2nLq
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id
 d75a77b69052e-5603de35e95mr52753681cf.76.1797432093855; 
 Wed, 16 Dec 2026 06:41:33 -0800 (PST)
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id
 d75a77b69052e-5603de35e95mr52753101cf.76.1797432093244; 
 Wed, 16 Dec 2026 06:41:33 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9dee80fc3sm6957411fa.30.2026.12.16.06.41.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 06:41:32 -0800 (PST)
Date: Wed, 16 Dec 2026 16:41:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Chen-Yu Tsai <wens@kernel.org>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
 linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 22/35] drm/panel: drop the orientation workaround from
 get_modes()
Message-ID: <tbwxhsbjhnikchpfryojcjllcgfn5tgacrgh2l4jeqoph3c5wf@j2lmmz4g6jwt>
References: <20261026-drm-panel-funcs-v1-22-5e3070a3478f@oss.qualcomm.com>
 <20261112143330.2576419-1-romain.tisserand@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261112143330.2576419-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22a31f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=3cdMHPLEaSdhk_cltxsA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: r3pApNig8ufMMLFRCJFRRP4y7IPBhL6d
X-Proofpoint-ORIG-GUID: r3pApNig8ufMMLFRCJFRRP4y7IPBhL6d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX52pvcN6D5d1y
 Zl+27VX0x6+dXDlsO4dVwDEzJKeaab86yNkQYgzQCj9FLrcwhOYwKxReV6/zAHolCXvUJ5M7Ujq
 v47wfxy1aClZzIdDEZ+Npv44KjBpRThtBThafFoWeumXRifIKRudgCU0IFluNaVOrprEtgbMqKP
 2qhES1A9/hleXTJF9NZhPC4vPPxumpqNEAF/iOxmmJQ/cRHinI8MI3TW1mgRrCp1WinibZhML/f
 FrDWTnZ7qAvAUv4RbdMTts0ngpQ5bLE/QU+cfk2tyFo/FJsbLAwN2CWh4sQRHKKk6GCZGL6Ab+l
 d/pKz+qbhVIalNDKrkXGhO5zlZI38/yoM9KAulMPsm3hhIfV1nGD56EFQ7x73vB2FxOiE5ENQzw
 DKw5Bkus5shuJ7LkhNAtOSBAOwLO+qSxBHMqeqlJeLqESTrdTBJDZw+y+pjGLZPVh586lWBZBjq
 RH/F7RxzENPPBiW0UDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX6faLFIvrSCsM
 bS+VUXqD+X8sNRT+runDloIlIgB1qmuFxcHJIwhhMhXJAZGi0w+QVMqwGnH90E4K8A912iCsXzU
 B610gDbbmPnUoPe70AlKwJYx4+Xb3vw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160058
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 12, 2026 at 03:33:30PM +0100, Romain TISSERAND wrote:
> On Mon, Oct 26, 2026, Dmitry Baryshkov wrote:
> > The exceptions are sun6i_mipi_dsi, sti_dvo and the Tegra DSI, which get
> > the panel only after the DRM device has been registered.
> > None of the in-tree boards using them has a rotated panel.
> 
> Two are on their way for sun6i_mipi_dsi, both A33 handhelds with the
> panel mounted for landscape use, rotation = <270>: the Miyoo PocketGo S30
> (ILI9488, panel series at [1]) and the Miyoo A30 (ST7701, not posted yet).
> 
> I sent a fix for this gap on 1 November [2]: sun6i_dsi_bind() reads the
> rotation from the panel node, a child of the DSI node, and sets the
> orientation on the connector before the DRM device is registered. It
> does not rely on the panel driver, so it keeps working once the
> get_modes() workaround is gone, and it skips port/ports nodes, so it
> does not mind whether the board also links the panel through the graph.
> Tested on the S30; it still applies to drm-misc-next as of 12 November.
> 
> Could your repost of 15+ take it, or point at it for sun6i_mipi_dsi? It
> reads the DT itself rather than panel->orientation from your 23/35,
> because the panel is not there yet at bind time. I am happy to rebase it
> on top of your series if you prefer.
> 
> [1] https://lore.kernel.org/all/20261109160706.2272332-1-romain.tisserand@gmail.com/
> [2] https://lore.kernel.org/all/20261101203406.1360656-1-romain.tisserand@gmail.com/

I will point out [2] in the cover letter. Thanks for the pointer (also I
commented on your patch).

> 
> Romain

-- 
With best wishes
Dmitry
