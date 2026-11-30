Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B7C606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 08:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFu/vXMR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Md1bWmgr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0748C10E20A;
	Mon, 30 Nov 2026 08:19:47 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F98810E0D3
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:19:35 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GhCW787207
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:19:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=; b=dFu/vXMRRQNmOm7k
 wDmlLa9ViIj6Og8mYbkIqLnk8R1gtAh1BCquLCiDrcnRlB7qylMiIqFJrEgn9Df5
 jEMw+kguweJAF7OVRZJYW+wt/+pKBAPv8j/JNOXlumUzrJzcpMdgWNr0uWAI0+fk
 KDekI/+ATjuexS18p4oWcaZydT9NprqzoYRnSz2JMQOZ1lqeEBHJ2aF+l66nP2l4
 WCjwEsFVq8KC+EXuVG0oefQx21QzcwnMAvI5/BjnsOp5iB6U4dKhl+d54P2pdh0C
 vnddKkYVsAWquslbV23l20CPhpcZG3miLft48QvyHGEAwANFmLIg+MXkDgDzULrR
 tZsz1A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d6ph-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 08:19:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-53657d237ddso15829341cf.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 00:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796026774; x=1796631574;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=;
 b=Md1bWmgriGKXeST1X+LTGBxTYVJkxWymR1aZ7i3+2QERubc5oGNlXpYWCCYLdwKv67
 xmMVQrNISNy2bR6L2l7iO+tHcZKreRgmtbJOTQeosXiHToF1UnrGtiT1KlaSoZY81ykl
 ss0yMlaMYyHSAylK9GyJQryoR4vU0x4FJxCE6gHSqDXwC0CQ54QCKSIkfe27ftjJLXTh
 odP+ffkoKhPK/3fkM+7LhPAI1C0fqDL+54t/mP+rKbMq3j5HWtXBPDYwViSvJLVNG0ee
 YsquabGxLJyI84FKfytt3HWbUDE89tbZAC7dmvsUKYuPdJhrGY8cy9ERu1QQ3d+tAXNu
 zHdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796026774; x=1796631574;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x/GSao03u6giRdejZS+RpDDXQBGUc4T/opPRa3qPXUA=;
 b=EgG1kEpeZoYGb2K6g7ldkg0gbBMODWlHxfWUuAPgu+wUuc212FuvFr6eSAKeu36y+n
 wWgnnDPAr66HriH69pxsnpHRC2tjZA+n4SWBfbNsXhDIwspK+aN1tPAklbU36XeBS3iP
 /Wxcr6eIThqviAHqMxAcoFUO/SYPBAfN5B3z5CpHgYAgJDe5CPn6bTwLSZbJ3CFNvk7k
 Wgq5pt5im+qKaHT6qtFmeNaetNEKwkbqL423Z6jEh273KIzsxKp+ok+S041nTA+kQU5i
 d9I6Z81A9Y9Ua+kOl1lT1TjppYpt7+98a5sLDOQ0rnd9F2TAM3NJWFZz27iBoLHinUTm
 QWhA==
X-Forwarded-Encrypted: i=1;
 AL+hErHgTbj/jCgxjEwCafT/G8fVDkJcoHAS14dWIdBc/rYyeRHsiexq7J8PH1G9oglXRHpM9A9kVoNEqp8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/ERRhOpQrFOzHwpZnPjIXi8FNMhQaQC+0N8LZAao4pjG7oS8xi
 2HKUfODphwP0/C2wVMpMZzd51IdleXK7Ga1aOJCd1f2APCr/WM9v12jkys9JDKJPBVMCgQaMVvP
 i1HpKslCu25voIFXiBH9ikgPun1+B5rSWAEaovhu6pqRvFzBR4denxysrs4UpR4EjZTKhn7M=
X-Gm-Gg: AZFdTZffePUGBKXgXQ89om0VFpV/FyR7uONCuFu2glupBjtNEPG31tmhs0EgucjixJl
 Ua8qu8NKJCQGd6Oe0nFSj91Gutn1irv5p0b99sJfYL+cyf1Nf9exV1huMJDxQP0rSkdFCImdpJb
 ItCCzlqAW40Uqg688jE61rw1KT1d8eCp1VQQRKbK1I+Zoj5BnGxLds/upyqN7uPnJlKfi9OUBMH
 Dz5g81DmmzmZ3ibggwJzftS7CcSTB0iRrQNhQxeOJ0ygVKKIjfhLkwiJEcP0yBLb9vk05OGeGdW
 DscuD+D2H5OkRtHXYkfrt7k6XgClOCyRn9Z30NCp2r0fWD1xgBXyxuadRFHse22LqS5MupyEcd3
 W6gCuyEiIggN00TgY1vO4LvAZTKANM7fdWQlWC15gj7ETXknspFHVTZDDvn+SBAwVc9GoEBk=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id
 d75a77b69052e-55d76740b19mr580222451cf.0.1796026774072; 
 Mon, 30 Nov 2026 00:19:34 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id
 d75a77b69052e-55d76740b19mr580222191cf.0.1796026773703; 
 Mon, 30 Nov 2026 00:19:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513ae68788sm1139652766b.29.2026.11.30.00.19.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 00:19:33 -0800 (PST)
Message-ID: <ec384633-771f-4893-9c35-6e752099dc2b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:19:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/msm/hdmi: Do not put runtime PM in detect_reg() when
 resume fails
To: arina.kharlamova@mbzuai.ac.ae, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
References: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 6yxCSs6GAleksS2dd5ad8Tjgcop9uWGd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX4w0xvf9R/yvj
 j9rujIgFhty0WFaYSubbSQNJCnHASB356lwiqwZXqSPEA7/ZNaAsEt+LrsLzX5Urdyqsv4jkHmI
 tKR4zPkC7s1HK6b1mGMah3Zn0pIxsA8=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d3197 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=zUFaLUPGn2b__EvcGCMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX0Y5rgxEQU4Dl
 RfNmOBNDwSqhRcWOlkoGGxwl4bdQ2NfALN5XzDkr4Hf27khAp5JFuHTNPpHxiJdffgLvqUeV2Ph
 b9IYT9mZ78Qz6AumzV7daih6aCB9XcEDuTLJNgX16BfR1uLkGNdGjtTvNGbClL4SfWxgwvGDmXz
 S5ePH+FZuagb24nDBHXQ4qA0rLaOPeQrR9/vvIuzB3b+6Ue0MZ/X7fBd+JHf7ruYy+nvAmd8JKf
 sxHbeDCxz/k6Wu+Y4l9ojG1+em6VOFffPeK9k005Rk6TGYS2R8p0mqdAiWFxFYPot/LTlBqItYA
 GLw6/NrY0M4mh+Z7bDOGGA36iH0k/AccDTEh5Da4LEjspmXHjBFxlLbmmO8qV9QILMsBqxdtOwf
 931oe/fHjf7XdElx1y4O0dZDmkAB48sXHMLmjIeCNPzaUKaYbT6qIOwJmzQ3aPTFOsbAfMSBLXa
 CFwF/Rzvl2LS9fDSYJA==
X-Proofpoint-GUID: 6yxCSs6GAleksS2dd5ad8Tjgcop9uWGd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032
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

On 11/29/26 8:26 AM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> detect_reg() jumps to the out label when pm_runtime_resume_and_get()
> fails and then calls pm_runtime_put(). The failed call did not take a
> usage count, so this drops a reference owned by someone else, or warns
> about an underflow.
> 
> Only read the status register and drop the reference when the resume
> succeeded.
> 
> Fixes: 81aa83419706 ("drm/msm/hdmi: switch to pm_runtime_resume_and_get()")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
