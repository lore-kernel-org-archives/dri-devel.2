Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C315606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 03:29:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Lf1FEDj+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B4h0xN5H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB4FC10E15F;
	Mon, 21 Dec 2026 03:29:42 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9849610E15F
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:31 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BL0v60p477118
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=; b=Lf1FEDj+2qclMp0K
 52KMLKXOCXR86swf+7ncyL+bts64ZYimfvAyd0NggIbB7HgC/36Ohci9RhhVmPU3
 YPB3XPh+lGMa8OAwg3rMUgC4Rn4EWpf0lSPFZkHY8gTFa2mhBxgEJjK/ABt4EEVH
 F7C4zab2kWHiw3CFbwJkh7dwSMlzmgHuB6h8Od+kf8/8+DbV5Ak/LieREztgtSd5
 QxKt8kzWUB8lMGbC9MkvpMKtJPEHYWr/nTwMiTTTdilMr0fYSqdOlDcaBwbnhrVV
 bX15vtshnCaHBQexjiBLyh7PjlpUD69eX2tfKRp0Sh5gX2vz5XQpRc4QPsS8Z2rf
 DaTg5g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8mcqw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 03:29:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b9abe6f07fso1231648a91.2
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 19:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797823769; x=1798428569;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
 b=B4h0xN5HYVXbWTYy7m/4yNW0ioqisdwZugLq+FYj+zjwhXsD3vYjDM+UOyn/vKoKBA
 KmCfR1+lwNpRGGgkYl9HkijyxjdTisLQ5DoZwymqJ2BhAXFogoydcuoK1al9lcxe7bIc
 dolCavGO3Wzba1X6k11yYPskEkrCwWjBisjtFJ6B7zsZG2dlwq9tsQY+4V3+X7drjq/E
 dss6t4wH6+KHpVbRhYnpV+LE9wH5w4rH51IYVVdHvcv5K6YmlOyUafNWMLq0+wvQfkpl
 X3i01QEGjxzMkoKI+/0pdygKRm165eIUJdfwk7phdPv47+LXKL2/qaoosZ5lDKIskqTq
 aUPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797823769; x=1798428569;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YfAH9meHTe2RZFl80fhK1fJixnDDOGOJ4+c1qplW3Ss=;
 b=tjm/io/YqpQvmePJX8x2wYJKgKTgi3dNCc/3K/6rwES6BmTonFoSyHm+RvAyRh1Kq5
 QQwi3gX5MINum5LSaBReq3ai1KSltlU5PWG3raCTIV6Q14A6ZIJOcfZuoX2JHWpg2hH4
 PMJ8aT1g6orDQMSwaSZ0CMmEPI8vTaCM+yXMc+evCSRP5+MH631cS3Y7bocVzi5FX36M
 i9VMftjz4C9cA806D4AqMwE+kfr83LJeLNfX8BD2RsF+jctIDKrNCPjVU+QSYNCrCzfU
 hp3YAT2XuuQf8eJK+ZYJMXkJ9BS+CJIph+SK15Zdk7pYa2alMzo0VqPVxK7q0wOjykXS
 6Guw==
X-Forwarded-Encrypted: i=1;
 AL+hErHhTl6Mo0MjEFZqgTWClX/GA3jli54H7wCb805FLbeBk4puIgnkcBq/bR+FxP/14QFCmK6W3GjtB0w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFbmD5O4iTlCy6+SeRM3JkYcdMJW1mJQ8taSYsfKfsdFTncNhAv
 O3fpKgOprwbP4pfD8j58Yho5PKiOFb6/YPlDPrLSqgX6fBFQgx8TiO5bF0W8DOVBcmNpLVnpc07
 ztDPkUBHqCrcyD3QDCrSUBmFd4dgSIQskF8A4X4aLfu5aoV6HhhE/uRG6auorhbpsA/RgLKE=
X-Gm-Gg: AZFdTZdRBdrsaP+AHl7Vdc8M6slsB5O23Az0B2h+Z55S+UaIxbGns2VB8lKoVh0Urum
 yard179KzmGrwwyBF5/ntF/WHAB1Qr2y9L6BlCQS9enOP/W4xXBOizQ9XeSst5wbilb3M9bZzsH
 0Q+4URSI1dKOZ/YQAGTvU+LYk7gG5BW83aZk7xlXEnlhv0Egsg/AYIvzOh5eWwgbtoLogRklYk7
 E+/cWjR0NxvjQWDpyk7A7hKmCr7RI16r4eWJ09eSYcgvFbp49ApFt8MyfaIOnS9Q9ndVkSCUYl6
 NE1IBv6qqPPDzFWlVnFyBT96b3tTRShc24RcyXX8NvXcz/jErsKkbhcSAVbfZ4tcetL3w8ycUqb
 0iTfbePjHQJoLA/sX8iydEkTFLSdr2fqIKAorMYbFDd6Cbl+l5RWygmd4prqjJ4BOrflQ//f2w2
 iah6QbH5hSWUNTtBIK0Q==
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b9b3a97c09mr4021519a91.16.1797823769382; 
 Sun, 20 Dec 2026 19:29:29 -0800 (PST)
X-Received: by 2002:a17:90b:5107:b0:3b5:32db:12d with SMTP id
 98e67ed59e1d1-3b9b3a97c09mr4021496a91.16.1797823768884; 
 Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb8c08bab0sm1136009a91.3.2026.12.20.19.29.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 20 Dec 2026 19:29:28 -0800 (PST)
Message-ID: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 08:59:21 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Ryan Brue <ryanbrue.dev@gmail.com>, Bjorn Helgaas <bhelgaas@google.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>,
 Timur Tabi <ttabi@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
 linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: GqsLWpyF4AzxUr356Otz1qbQuPyLCX0A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX2Grz1iSLurA9
 iN7xX7GLytOAirDlHEtX/0hMY8tYj2zFVVgSgtfSTP0ENxagBEOBHxFQzEO1lvSGnIVZGECOcDK
 rYH+x1eNN3B6FAEk3wuCd1wmBoDXR1k=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b289d1a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=yoSAFr9Fk3RZ6z5cpnEA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: GqsLWpyF4AzxUr356Otz1qbQuPyLCX0A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwOSBTYWx0ZWRfX77SOCPsnVper
 GUdzkjVjzDu7+vkAVaKvemUYCOGtpBYGQp2XJ4AICJLejheTXHK4UMbh4XZ3N+SrKpL/LVwkNM6
 6nnh9SEdeaS5Wpzs8Ahc/H9bZvxawlAH2Ey0p1iEE6KWNwnoiWGXXpsejUKPKNOSOnaBvzowGnR
 UWIR5+hRwXlT8Dot4p4mIAEuXABw5D/zXTSzARxugeDdLonEzgmq9M1nYQ/SKuJJiYFLl3BmZEP
 utPoGCKtmWyUnOR7KUdDgNeFrwsidHpaFURoRZ0Io+vXuuYN6NTdqyhvHiQGstRcHYJlc6RWTAR
 9DX1uBjIjAuNLp9UYddKojihuqxAXPPjkffqYyIHQ2wpex22llh4XOdU+ZzXyPbz9UaHYzF7gbk
 lLkw3jdbUdBVJSMmPJAx8EmHPENjxwc3eCJKwo69WmxA2M3D5Di2tcMKKC1XLsFHbM7RyxSBBxC
 AFACXPtykWhkXKsq0TQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210009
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/2026 11:07 PM, Ryan Brue wrote:
> Hi Krishna and Priyank,
>
> Thank you both for the reviews. Since you're suggesting different
> directions, I'm not sure which one to take. I'd like to hear the
> maintainers' preference before sending a v3.
>
> I tried Krishna's suggestion, and added a DECLARE_PCI_FIXUP_RESUME quirk for
> the AMD Phoenix GPP Bridge [1022:14ed]. It clears PMEs that have the port's
> Requester ID, and waits while PME Pending is set (bounded), and leaves any
> other PME to the PME driver. On my 16APH8 this does fix the problem, the
> dGPU stays in D3cold, including across s2idle. When the fixup runs, Root
> Status already reads 00030009 (the stale PME plus another one pending), and
> it clears both.
>
> Priyank's concerns about the quirk are fair. It would apply to every system
> with that Root Port, and it doesn't synchronize with data->lock. The port
> only uses its own Requester ID for its own PMEs, and it's resuming anyway.
> So on other systems, clearing one costs at most that wakeup's accounting.
> The race would have to have a real PME queued behind a stale one at the
> moment of resume, and that PME would only be delayed until the device sends
> it again.
If we do it on the PME driver, then you are adding this code for all the PCIe
vendors, if you find some problem in quirks logic try to fix that.
>
> The alternative is to fix it in the PME driver under data->lock and give
> anything other than the stale PME to the work item, as Priyank suggested.
> That's close to what v1 did, and covering the suspend interactions there (a
> runtime PM reference, flushing on system suspend) made it noticeably more
> complex.
>
> The alternative is to fix it in the PME driver under data->lock
>
> I'd like Bjorn and Rafael's input if possible. Would you prefer the quirk or
> a fix in the PME driver?
If this is generic problem it should be in the PME driver, but it is a problem
to your specific platform, so it should go to quirks only.

- Krishna Chaitanya.
>
> On the pme_poll: as Priyank said, it polls the PMCSR of the devices below
> the port, so it wouldn't clear Root Status.
what is stopping us to clear root status with the help of quirk
>
> Thanks for the probe() note Priyank, I'll fix it if the fix ends up in the
> PME driver.
>
> Best Regards,
> Ryan Brue

