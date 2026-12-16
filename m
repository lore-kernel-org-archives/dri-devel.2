Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F10606A31D
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 11:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BdKy329L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8rusz0D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB3D910E8F1;
	Wed, 16 Dec 2026 11:34:45 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C6CC10E8F1
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:34:34 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BG8B74f3805165
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=rhZJTQk5uPz6hD+ml4xvZHd+
 5QMT5lyrZ9MZQ8vLiRI=; b=BdKy329LsKYTuvLmbku+TbGWXRbPDeuovkz2ezIs
 1cTcbvYJSibmjXdSX7T8YIKsM4OEC079SjQqoAaOqlObidgDhPWv/OHARZYgM2Yk
 cgqRNP11Eie/PSkl04FitH24CRHnavTRTOxCUBLc1uZn1pXoJ4E7EFFzjoFHvNOt
 NIaj/RJlQCzwQFkYVsN6NTEPFG6sp5KqifsD+ks6956jPCbnmthTedUiaeQa0/em
 Ev0XLtK9cL5y6lFZZpXEGYmDooaxRDun+G9j0CFOk+JtsdxWUdqkR5X0ssIRwcPi
 jTb9tELeGJIcZ+IHXAB0aU268tKfsRRPbA8tp7/kbWm49Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs2e34-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 11:34:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602505b32aso18213241cf.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 03:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797420873; x=1798025673;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
 b=J8rusz0DbJynGYc27G4IPckVrLDwUbTL/dtpwiRtoi+M0Nm0ymhcgWhb4PkuirUalY
 cEqTOogMse+uawjk6D8yiZnFTwdTf1xijiYokufKLblSzK4rkKrr30hhh3wXJKYJG4PU
 1PwXOsJD3DYXGNDE9G8Ad2joluzS5o1KOyHypP3Qhu2lCvv6Wq1uEd5pO9yekE2V3s0e
 MEKRlOOwRkDrJcgWP/hPP2kd7EYTz12hhjF/NBxJmDyC1LjHHUg5NQFntuUmgkr0rsOZ
 kRz8mUMx77QWTtoo56O8jNPryYC0xoKWVUXX1Qm6sfc/jnQhPGyoJzz/OQzq9Kxs8m/A
 vMGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420873; x=1798025673;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rhZJTQk5uPz6hD+ml4xvZHd+5QMT5lyrZ9MZQ8vLiRI=;
 b=AqsQ0EO7JLxNI7XbpA4eLAH61L9sfuK6sNQGFNdeG1U9wWZxKjwgWYURHTMgXNmRQz
 kpkNlmE7gliYU01POz8z20DwtJw0elX1of93YeK6bjq5+QJC1/g2ionODNhJEB9AISUq
 Qk3SBhdxUDwXIx2UqKBqSD1DDpkI/CHY0/z30KUya9pfIjWpK+BRwME8HulyOYHu42c1
 TLqKmvFurxziHxXXz7IVOt0z7sLEkeZe3QGE6XeR2OcuJKEHHAOVg2aNrmNAhcpCSAUk
 4MzgIiOvL3G/KNRAQgVGTe60cKD81vq5/syMYNzgmf7l4+yPG6GOq11qCtly23yDmVUu
 t9Aw==
X-Forwarded-Encrypted: i=1;
 AL+hErHootBuRPqHsdo/Ncq+hGFTmNPNr6cUS7a3kdYZtWnc6n2J08JL4Ez9IziM/Q5IDrtKiMFqFNwAFWs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHoD8oe0q6pf3NX5N+qjMvkUTvxWRRBdmtvsszD1Fz1bU4Zpcuv
 lTvjjssYb0+pF9qn3plYCcJ2AHPmiwxZnKbFZhTLO9XQZWeaO3Mtkd+gY4/K53H8M91VGx7N2kU
 WDjBWhxIz9vsJWp1ai/GdyusqBt0cJ0CuS/jlPkHxDcfJPRCEahsrCnhqvTO0CsYC1+wd9zk=
X-Gm-Gg: AZFdTZe7kWd3CVge0mNeX2xF8Pi10a99uNq7EzacKSk6ZJiJCrvkMGSMNtFmioPhkkF
 spCQFJJmUUpY7bXnwAVImJ14x6T8AzTAdrpkqkqM0iKuEUYeZNeTN99BSEea2XYSWUbTfyHr9m8
 u8jeVAZkud50ZY6G1umLwDSOrc+r+myKRJYVElXgioQuBFThAPdG20ww7pEfQKzJ7TB501b+MpX
 Zpqp8fYbXuP39K+UTafaytC3ZaD+6/eMSVoyMRoFUiPP4Z4qnJ/FuZ3oLlD9Jl+TVekOZiSOO0o
 kkfPchTdIo6214SjjwHJtHzUG6ghnoxaZtGAn82kOimW9ulF0300gLovyfhekHUt2RKh2k7M7/9
 8q694Ixl/9MgGOUlf1pf1lDdJttx6pP4MX9+NRE1e9xtcJTuUMKzDPrCXCm0AbCJL+IRXBfj12U
 8=
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id
 d75a77b69052e-5603fe44ec4mr27209601cf.29.1797420873042; 
 Wed, 16 Dec 2026 03:34:33 -0800 (PST)
X-Received: by 2002:a05:622a:34a:b0:55e:638e:b464 with SMTP id
 d75a77b69052e-5603fe44ec4mr27209021cf.29.1797420872321; 
 Wed, 16 Dec 2026 03:34:32 -0800 (PST)
Received: from oss.qualcomm.com ([209.198.149.98])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm115733105e9.3.2026.12.16.03.34.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 03:34:31 -0800 (PST)
Date: Wed, 16 Dec 2026 13:34:28 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Jordan Crouse <jordan@cosmicpenguin.net>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: Re: [PATCH v2 11/17] arm64: dts: qcom: hawi: Drop invalid GXCLKCTL
 fallback
Message-ID: <hc5lq2u7d3neekqstmbnqazblzfvlilelbckelaaebg3lwagvl@pv3gm5aawppp>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-11-25da554ab8bb@oss.qualcomm.com>
 <af6o6tmfr45oxt7zft3gdppcer2v27twsavpsgurp3e2z5nt2f@3va7vii2cwdy>
 <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-flying-meerkat-of-acceptance-b51e0a@quoll>
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22774a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nW3Zyfb0vyv1VB91SdDDGA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=RinT45Mr5fC8sfKEf8IA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: gc5v5ssGnYLyYJiN94MZgiWrN73McSoi
X-Proofpoint-GUID: gc5v5ssGnYLyYJiN94MZgiWrN73McSoi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX95+Fm7DUitMy
 nFytvM/Xd8b/N3zGlNOBpqotBQbLY3+GjVVPAxZ46S4UiozA/XVmrYJ7CcXRS+mVikeRAkp8s/U
 ASao3FP0mty7KQvSardhAmzqLwwfXPs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXxyLAdq13SpVX
 jqVgNOog4LW1cJggho3EpD5o4nV3h+s9ojaB2Ju58b7WgbBULsT4Srt86tC9/Exl5TJRJA8s2CY
 4dUhzjc3OhMnP4lLNLg//lB/1cN06+bvGlHgYSbwXFikCbHTDQZPDzoYu314TihpAgDDDQwedp0
 Xi5ZywaloUC3kYDprXt9hh0mptznkqEZDOB72KEs02gH2HdQZeytvlQhz/H4KeMQ/5cWfvFdqCt
 9DoSZGGqJRiYPFTJ5GHk9nKSuVXCrV6O6dlDFT+P+1rokseqf7wvCKvOl2J8JfTDQZR1iEY59mI
 MMx4sU4gD4Th8xLqbLxpInoV753Bch6VQH92yH/eXq49NbODC+1bJMKS2toiNA27lgyWkH/AUBV
 z4GxC7CBMReY6lzx1yVHGw3NeXn8bEMFHGBWVDTwYBe8yG6iSB3t0gAV4QjjFmymyG5BEauTn4w
 1fYV5q5HdUUxCNE9RaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-16 10:07:39, Krzysztof Kozlowski wrote:
> On Tue, Dec 15, 2026 at 08:37:02PM +0200, Abel Vesa wrote:
> > On 26-12-15 19:00:36, Akhil P Oommen wrote:
> > > From: Taniya Das <taniya.das@oss.qualcomm.com>
> > > 
> > > Hawi GXCLKCTL does not share Kaanapali's register layout. Remove the
> > > Kaanapali fallback compatible so the node is bound only by the
> > > Hawi-specific driver descriptor.
> > > 
> > > Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> > > Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> > > Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> > 
> > Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> > 
> 
> Commimt msg is not sufficient to justify broken bisectability and users
> of the DTS (including CURRENT user, so the branch where this is going to
> be applied). Please do not accept such compatible renames with such poor
> explanations.

Really, register layout difference doesn't warant this fix then?

Or do you want a better explanation than just "register layout
difference" ?
