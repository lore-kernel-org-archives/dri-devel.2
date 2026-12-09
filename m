Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F66606A31D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 04:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PncreGeD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4109A10E67E;
	Wed,  9 Dec 2026 04:43:29 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE8E210E72A
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 04:43:18 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B94RdpL1909236
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 04:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=; b=XbXoYQtq4n/ZnIY/
 VngfaaZ3gqXGcLwR00l4ln7/d0kXWuarIirGtuYzQTli4xZb2DGQ7mkPahDdFjSq
 Q5rz1FgSiUTxnrK54FyFIDoCTf1yKY4syWoVHmX5EiG6TUqJObZj2QMVYQyKC3Lq
 sWJIUFaeYYoEy2FLexzAboeSQnzT8h0IZIvd+vqA7HKXmT+W6uSWp2NXz5dr6k6C
 MlBxTyMEpVNT2qiRNREgaKadIOw5Bl+LyFFWnN5Ie+qilR5ImhNROe7VDnBgxN+s
 UzbwoEsZRRJ9uEzwr+AcNNou9T/xAbLeRbRAod7JwZ+QZoG96QFFl8pmlfnz2aX/
 bEp05g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf21n4q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:43:18 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b41333cb47so338065a91.0
 for <dri-devel@lists.freedesktop.org>; Tue, 08 Dec 2026 20:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796791397; x=1797396197;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
 b=PncreGeDTbF8XwPirQyLHIw80Va5N3eDmxsjXY67Di6osQNq6boPdNxiwjanaHLPT4
 /H+AZY0xwKVPeCmSi65gpnHV5P9fiqu1jsVo2nZC/dc+o5e19DvZq10H8+ZJhThui3XS
 BGjX4vr81PplONHVR8e+ZJLwLjyLcDI9kqABUgiBw9R8CpFaGZjW0XFnIKf6GvC4b3RF
 IcViM1gyhrrsQAJ0tttywJAnk7ltmkXRSn7YWrHRCgY9/7Va4sOgnEqCQkJjhz294hsx
 PJnB+VqdxT19bi++UMOlnXWZnp6DKNHABfyplWB0NSxFwrFe2V7n+G1O2i1M881RJGLA
 TlKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796791397; x=1797396197;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
 b=JCVj5sO8BHlDjzvYJHG0h5TyWJ9rmEIDbIDj39MqFr84rNl+g8wQdQDyDglaXgCcZz
 jg3ji2U+wYm+U/XZ3OUkMZLNf3p118fspRcRKvG2ustHDZjnG9dNzyIULW3yNvuGx9WL
 PG2PR58Uxnpv7d+TCjMSKUOLKMfzg4P6jwTJnB4J8Dz3n1vS6kB/6L86rJxlfK0Z1UUl
 22sqMzxrh7jVLtvJsD6huW/f/uSQ9da9eLXmajRk+wgAchZtuDOmHvleOjfFIBwNlK8F
 wuHyTyMEXhGeQGdQ5ZaKmMRkQ36zBHcmfZHDBuinYzwxhpLzOzqwagc6Y/1d+y2NDDBK
 QI6g==
X-Forwarded-Encrypted: i=1;
 AL+hErF78imNbwnL1xrcLd9WtWMe0UMRcFMfdBFlRYGVVpILaV+kLzNAHWf1v+WFbqyi4zi244TFC8PQJXU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHvAvqfoa8UInB6jbPnnXOm1QZxY9GHgwdrl8vZWVQFa96wXYrS
 zBtgLyOJH9wVz17OqmUUfvQWdagXD8JwVZ771PxZs2TOWMgRDKkc2TNX34bZvIwV8Cgugbjoezt
 DUPwYpe+UaSvZdUnRYB1tC/HA8gp/lb4KVZoyIxFmnFiBPeIa4BElba0cMMefW5oWD6Swo60=
X-Gm-Gg: AZFdTZdJjPytcgYQeNWrNhTVr+6iCTrrSIvW2gCXxaicdrN0UVSdCx71MDwFkprYXLc
 1AmC9MjnmIhjZgX6ABshyCZ+C8uFQHKXrwDjQTlkAbs9CoQUDw7f5CgZKQNbpnInB5FnhWYv2QF
 uNFsemS0BRefdaCtAQ/iVnadvKPq1WXH9OiefJOrx9BagceafEXkj8pbo99CLIq/8GvcK/34RVZ
 HPOwZwnUttmNwKusvD08AdIqoVBI+EdW7kHjOGmglURJ5Xub9sDJMwlZhMXsoxQodpF4JuffFtb
 fyPgudQtP9foBbGzagxDpt/RhTNBnYCURDmoEg7DwkuRck+Jr3Z+yN24ntOp7n1evwe1ytDIvmL
 j14lSMhR1ddr3eQdZoKGC+SuhLpidraWhDsMkzGeIolJZ68MOD65gvxe0hF0MTrHUJuT+rauAJ9
 AVRoU=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id
 98e67ed59e1d1-3b86f6db0e1mr1984687a91.32.1796791397511; 
 Tue, 08 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id
 98e67ed59e1d1-3b86f6db0e1mr1984677a91.32.1796791397055; 
 Tue, 08 Dec 2026 20:43:17 -0800 (PST)
Received: from [10.218.9.97] ([202.46.22.19]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b884b0c9fesm222542a91.4.2026.12.08.20.43.09
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 20:43:16 -0800 (PST)
Message-ID: <10557d9a-d36f-4b65-a41a-3a8485fcd9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:13:08 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 02/10] i2c: qcom-geni: Clear dma_buf pointer after
 releasing DMA buffer
To: Lee Jones <lee@kernel.org>,
 Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
 Andi Shyti <andi.shyti@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>,
 Roja Rani Yarubandi <rojay@codeaurora.org>,
 Akash Asthana <akashast@codeaurora.org>,
 Wolfram Sang <wsa+renesas@sang-engineering.com>,
 linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-3-lee@kernel.org>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <20261203183214.1939736-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: efJruVyXJgGb1xshwt-HoIA8bOMaPFUJ
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b18dc66 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VCuK1kI2h2WpsOX7V50A:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: efJruVyXJgGb1xshwt-HoIA8bOMaPFUJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX48obgMsEzYKu
 Y06Nq0YdSeVshkGYSM5yJEp6OwVfWa5Au6/izUd5SDumEYO9dtpMP4/Z+SBVE89fnVnKpwILw/A
 QDswLpSuqJtWj6Y57M8g0kOgyuX3dnuw/MVBVEozpoDQcOEt+T8GriKOX5aVhqmvCXhFpJF3sEF
 Q+RqDuXzXBJJRXcUNOFRtldg4kNf53sq8hI1lDp7yCZMbUwxO02XIeq5lHvdEhg7xcRhxCGB7OB
 MI43zFCIabBTsDA7Up7x1e8IQmQtUmC7TIurBP54kl3FdPNFSgBseUsPVLa9RCNS3f768/V33MC
 Qh5PQQuHhq3oWXSFDDeEJRaUDUqShtz1eV3CwRByt6XyrRXv7XwDKYz7RqOdOGamcWutfHlfLFB
 joyWKvNg4z53KAWff8740eiG1xnkQhoPpgSJBWKojaLmzqHpjki9MssUuFXrerQmstoSTVVhTR+
 gfJ4vmTKkwWZUrnWnXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX5xfD9i9dTR06
 KYtEcxr8swfT6fT8PWMNtZAuTkI8MI8ym5zCOcXvr1dNzwIbZtWuDRnHgl3MfEbIXscL/X+Kj0D
 LtW+PyQjgE+LOV0IXjDkwketFj0sKSc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090015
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 12:01 AM, Lee Jones wrote:
> geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
> gi2c->dma_buf without setting it back to NULL.  If a subsequent
> transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
> gi2c->dma_buf retains the stale pointer from the previous transfer,
> causing the cleanup helper to unprepare and free the buffer a second
> time.
> 
> Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.
> 
> Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
> Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
