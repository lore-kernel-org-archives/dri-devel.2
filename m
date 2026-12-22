Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C7B606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QNTzCd/F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2375510EA4F;
	Tue, 22 Dec 2026 14:45:56 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5DD2E10EA4F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:45:45 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BMELX37465050
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=LtZvMTaAH1w1Yzr94NiTasUX
 AxOp49LWoH0evL8B3fs=; b=dSKajSAkE1yV3ZncSKDw4OSABYyFLQmmoBAitG1v
 yXd2yTMhOD0TepKeDCRZQXSyF/Zw1UVmWJA+5wdU1SOBpgRWT+Eg9dGANm6qXBah
 hFa9nwdSxhTBiorBLLlXtNbq2a/5d+XECeoSaEYELyzpDRYZkz5RQpQnpWuP7S/1
 atcVZg104bOPVceGytga4zQkihyv304n5LqGSWCsT9ZBP6Vr9ZnLaRrtq7BBAvoq
 ufsT8gACd20dcq03j+ekQ1S5EwC5/gnC4Nkw+CzSLfQJgFeH8m+Hg84hW9AwzLvr
 5CBwFd6cCdUM8WrkgiZVsvVZAeb8Jd8+u/rlwAXTthc4Gw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1thme5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 14:45:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so142247585a.2
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797950744; x=1798555544;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
 b=QNTzCd/FSsvRMdgHGyXz6Hz9b+VIu6NP8DHtWx7qxO2mBhTDVzY+QdJYqHHqBpBslm
 5sAKqw+1u1XIEIrgodwVYH6Qk5JtbqudC0aGFgIw3KuhvG3dJjtYPH8jcsFhcoGKFqBg
 IhUPSLSbUMIPpNG/VW4+sm4asmpz1P/7OSuhYNI4MkTMoE6DoRdFv0FOSUg7APa4o6Vz
 JcZuj8ULcoj2n4dzvVHZd55bVAvGsjm8yo3/3M/iQ62nQ9jR7cBMLEMkSazjEklMhyuj
 HK2I55fQqeF7BFSiDo8M5q/OV6XDwfoKlOyrUgolkcjWrn3ai6vM0cXFj+ymmAr8ERzA
 17Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797950744; x=1798555544;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
 b=hpkMFUw+8MpbbL63dMR3ea4yAEjbTRJ4T12TrVQ3LKyp7h/eq9AVue2CCLs10McSSL
 Lf2EcZyREMSdwTK2mMaPoG2A6FZM/mnBAU2Ap/MVLxZasW0qeSAAHLHcJSH4Zd0jN31J
 nBgKs6ToliAMDjahkkYrlnza3Buk0Y9nqJFL8TGnki73kXWJL7gePdg+HyPG+tIKls8U
 aUqL7pSeGy6ZFH5RxIy0AScC828siH9DBcOMz7Oeb3szW15V788m6mwtsy8Z/JQDcTlT
 FJQYhHvhc08w4x5nJwF2XxLGyt6Rfyg5AxiNZ7XQszagV50Wh81vjl0B4DzYwiHhf01r
 rTSA==
X-Forwarded-Encrypted: i=1;
 AL+hErHl5e5B//3m9TE5m3xL7VtqonBP/QbteYqZ7n5+wgB6RalifSgoyrRni3Uh0Cb7U+tJU1tEO6vEIO0=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFw95dHbwy/TOqjjczfvRlE624DYmx01As/LcUZqt+WrjuQte/g
 JoFOysDkaqVjqM2Nz6xdoriYkKUjYM2UuTBfdXnVXkOqkOHqQaYiPpagruPjyJamdlLW9OqX0RO
 Atqx8vYW9OKSuSZSha2UaOn4haIdSSar9XaLPIS4/o+EZ+RwzTYXt7ydKt3kkCMR76XVTf5k=
X-Gm-Gg: AZFdTZfqYzbl4OPp9HGmLTZSONVSW+7hZMXXsCkzt//6ctQHZB3i7dmzNbktayl6yst
 4BIAnSqLOdZzGu29LY8rYvjWunwHcyGlUWuhc0OMNdZUdZjkJUvmVvCvYnEb04I8QuvLLeIG6gW
 hQAD9dMeGY+z8zbM1GCNg4XDb5ZRlMVqk2PGdeEpnJVpPXc1PqkHiJuxLDLRWxtoQUw27yTqxg0
 n2YiteKDwTN21ccubZrgU5Ke+xy9NRwA7zG5Uo581zKlsiYqy+xHiU6FVlU8OLQxBrPoB76mjRh
 q19pR7x22ff8TXbZHIGHSUYBqNpZqi8p+hAx7tAmvBpQ7wWuXChmrfMeKRr+QY46H0PGVU/Kzwn
 tGI8R43js5M+FCtXA9dlnrc3+n7da2C+4MhVSGyDAj3IE/rMfc9gE2s+NEoIvukBYc1u/F8VNu8
 eXTr4zJtSlt2qO8gmmGZwr+rCT5g79P/UfudKX+oZGpUZlrZQg1NwA7uwsmw==
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id
 af79cd13be357-9562b268fcemr424298285a.14.1797950743484; 
 Tue, 22 Dec 2026 06:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id
 af79cd13be357-9562b268fcemr424291185a.14.1797950742986; 
 Tue, 22 Dec 2026 06:45:42 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57ea1a5b6sm2105501e87.73.2026.12.22.06.45.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 06:45:41 -0800 (PST)
Date: Tue, 22 Dec 2026 16:45:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Message-ID: <jv5lreg3r2t33uw35aneojnid6vuh4hmtwz7hp6ekpyqfm6td4@jvz7oc76zdp2>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfXwPnMn5mvHc+J
 CLQaal4o2DOx3V5zJUeV/TyKItwyypSehbG2fLFFfzIUBsvBMowYVoEuxVIwBBOj+EVlZflCWQX
 tOdBO50UOsnPdjdv4MtFiWH9ad8KaEc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX+aZog1c42aSE
 H/Zu6OxqgjGRUHwZ7R6B5hmw/olaA4jdIbNapoX5hCcm9GNDUdc+W9kNtHgkfILGC0+1jPN4j7K
 sSo0wTMtIG/2yPUPgvcwwUjYkNTzXt0MxX/N8SC0kKyTriTDPGsW9KMFUuQztrL9nJBIe4ssOX3
 SuE8O6CDzb4ZHeX5sAB43pfictpCb1xV0wB/m0i1xUOCyl0pK43a4ckWJxHONnFHxKZBkaLAx7L
 s+nI1ZRJ3IyhW0W6S4t0II1ugtNrEYqNSzPspsS/9cgNBsQPeow60X7THoMUz8G8TiqgZ1omJOC
 l/BtXoBdxt+mLgLxks74jdDS9WNjATE5U4Un2ncH/poeU6SJN64G4Jba35h7lJ6Y5ByXjRGAhYC
 Xoe6RSOeFphHm0cgccjU5efncLox9jojDNrDtmmy2zOtisw+52NfbRymb3lGib7O+Sx+T24Q491
 uP/ukj2RwUm/VPIO3QA==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2a8d18 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=V7AilBcXzoWRsOkWEVQA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: 3uHN5DSr_2qM7un1MC3CDgGCz698Zmv5
X-Proofpoint-ORIG-GUID: 3uHN5DSr_2qM7un1MC3CDgGCz698Zmv5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220042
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

On Tue, Dec 22, 2026 at 03:32:17PM +0100, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
