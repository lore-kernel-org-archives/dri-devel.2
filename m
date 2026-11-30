Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B8D5606A320
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:11:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HYAV4Lm/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6JxhwRS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3DB9A10EDD1;
	Mon, 30 Nov 2026 09:11:38 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1810710EDD1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:11:26 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU7DgfX265140
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:11:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KOkqHc7EN6pLogLULj8r3WyNmBg4hki7Ohj1ceeDpkI=; b=HYAV4Lm/vMn/OZUL
 a5WCLEEm2/SgQSul7AE+QO9q1uFmDenMngOe5eACDbE2p5MMlw8d03Vdl/YjE+Wy
 BEwQlZWctG5UaZTZUZLOfh/qZl7d6cusEjAti0BQXPGMhGIhr+Qa+jnkkq2bK/qW
 8d3B3HeKSIjreBaspYLUnfOQhuevuUixTU//EV1NU5NktZZWdZ77S250c7XA1jyM
 PKHqKztvnDRXw50pmUmPZSyKv69cS4qx9s1N4uIrzzW06Z62brnG7/udVQZoBNcA
 0hDX6lBvmpx9Q9IwJORL4fvb0Vdog4R36PvSrE79Tzn/CyRSjfnWXbxuWV7rv10t
 TgNOwg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgf5m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:11:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f0291cc0f2so129172505ad.2
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796029885; x=1796634685;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KOkqHc7EN6pLogLULj8r3WyNmBg4hki7Ohj1ceeDpkI=;
 b=M6JxhwRS5RpOuScblGpNCA6+eTybVewpidWb7cFMiLIYtUHGUDKavpfIKAoUwC7+9/
 z1KMU2rB7/kow9uJAQYsHqiv6Af6KNFWknJQm0OyBYG1t46DSvHq91mNhJ6mylO8f7IY
 9UnijBzgoGVo2RN6bmXJL9/NasWMe62KdrIjhGBumq39DqRYYDhSKwfjouCqGWnzHStz
 EDzTXpROr9N4goHY01xyn9iFnyDOc7OAAMr9umunVpjq8P8Li6AjkOx4IRQIvcbEFU3i
 Uc2tlOrcL87mpjx8dAHkGc0EauqqiHsKMN39bo2SdBBYEtKBvohRfEsO3SF1kLX5MTH5
 uYIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796029885; x=1796634685;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KOkqHc7EN6pLogLULj8r3WyNmBg4hki7Ohj1ceeDpkI=;
 b=fy0Y2sWjc795ZPYhghVUt1AY7ZQUXIrLXwt+kdep5SybQXolGepQHp2NHVJlf29xiW
 WqHFN22f0k9zMG91Iwmx2i0ANZKUzlfLUF9em4y/Dtk0L7X8Bd1JSLnb7LBbXiavIPHt
 UIwLMiezJZ8ImQ9QJI48Sp9NMkrPX4131+A2jRtPaGcleM5CrUBktOJnqeUphb3zF3En
 VbPD4SYO9XlJZHyrWeqsktsYVCKyMCggQPmdKFr6c5xkhbGsO6Z2bszbMruF2bXkTheP
 aS61ZEpIh8vQG37vp6VOm9LWiR3v4NqrXohNO1JmgJNK0zr5/1y69KegMDzJSiRCY8NI
 XNpg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxSoLrVFn7HBGxZ1Va5kUXL9Re7smulyBW4UCEK9iL44sxRi01enR2bY51pQuQSsG4+lC0d9MlcKU=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+I0FKyz/XJ+qbVBS33RXC2ldoHLnov9UaRf2zn/ufcTbo0vFmu
 hAyY7F7ISOibrhQov+T5qdUTSY4KJP4V2qZppSViF3sfsPNWi2KKMZVpKT6sZU3ICGbudVJ09cA
 BxwSKRQf1qzRwyDx2aQT5oNuDfQW2bRWYvIqttXiFmTjP+sd0fafjfGXLM5QM5k24D2ovonk=
X-Gm-Gg: AZFdTZdBiDhNSpPQkWjqjzitll+h7cuGGnUL08s8l/vnj2aiG2g0U09gZ0EeHKSNgb9
 coeS/bmUrJl/X8ySrsaKKd/bBqTM2/6bWp5IRb7xtrS/T3VZuBOisihnmb6u/bR/UyzCjpP1E5d
 ODrex15h4L25E+2R3lPCp/e3bqsPOmMj1YOFeDgvdE2BxkeNiFG6RQs9iPph82ejgSmlMjd5fxg
 M9gqEH5K7x2lO+pzeqv++nCf57r2ksT3+Vjjra+r/S3wgKXPZhieFnzYZAViBAlm1kIZ+tY9kge
 lT8+ZTG/Ms9cDTg6Xtr9DqDT9vtQKG3UN70zpRg+VTcHM0vh1+BZcDJqxjbEbNfFK6+/PDRvVRu
 Wz1oW/ce7NEqT9q5ZOXo8Iv30H8ZsaoHGxBUCG2k/Feo4zjk6236M/6x0RTMy8ui1Bm02FgJiqG
 Fw0lt/kw==
X-Received: by 2002:a05:6a21:6812:b0:3f9:9975:4287 with SMTP id
 adf61e73a8af0-4014db58a21mr35257809637.45.1796029884772; 
 Mon, 30 Nov 2026 01:11:24 -0800 (PST)
X-Received: by 2002:a05:6a21:6812:b0:3f9:9975:4287 with SMTP id
 adf61e73a8af0-4014db58a21mr35257787637.45.1796029884284; 
 Mon, 30 Nov 2026 01:11:24 -0800 (PST)
Received: from [10.219.56.91] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87285c14fsm17271090b3a.15.2026.11.30.01.11.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 01:11:23 -0800 (PST)
Message-ID: <2c58c159-3062-4afd-8b28-0c7afc996345@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:41:19 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] misc: fastrpc: Add cache maintenance for non-coherent
 platforms
To: Arnd Bergmann <arnd@arndb.de>,
 Srinivas Kandagatla <srinivas.kandagatla@linaro.org>,
 linux-arm-msm@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, quic_bkumar@quicinc.com, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 linux-kernel@vger.kernel.org, quic_chennak@quicinc.com,
 dri-devel@lists.freedesktop.org
References: <20261124120604.2640046-1-abhinav.parihar@oss.qualcomm.com>
 <6db57a38-ddf9-4345-996b-82db8a790b7a@app.fastmail.com>
Content-Language: en-US
From: Abhinav Parihar <abhinav.parihar@oss.qualcomm.com>
In-Reply-To: <6db57a38-ddf9-4345-996b-82db8a790b7a@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX4qWfqobRAtQV
 ZseFHbCl8p3Ze+wwT0Le2IIfH31k8wK7NupQyiHJbJst1jUqdrqI/jYXZfQsFZaMFmSNVyhIj5t
 Q55Oz+VAl5a85oiBZXpq/LjgRlJCnB9FE9/Z4Yd5GFuJZmrkAhHl+8iCvc0ktzahxsgTZiS6C75
 Ccm+EpfjNZfFf4wZBh3kb+io9/QRKvQvNWtuq2g3c/9y0ieewG/pGTsBoMsz4Yho7J9x79ULE1S
 s+ASlsu0jWY9gT5t6CKSho3xhDlM7UgLmJkJJ4PmxhRATwczZXYEZ779xnZx4egn+VDSJzmRMKI
 NEs8Xj0wq5EaRSKwDbyBPXzhFhPf0SxmEUfwmdDG75MTKqLGWJOtfDYF+HEcXz/DkVtoAOx0fXF
 qMRibZTl/s5pgRSUyx8iGFy9rLDa5iGWyxLsmNQt3eBMmG6nLEWCYnFAtTWUrL52Tl4T54olUHL
 GH1mJN70gYgpwwk1fmw==
X-Proofpoint-ORIG-GUID: uqOhZpIXgTReVQCcGPdJze_B6vWZcaHq
X-Proofpoint-GUID: uqOhZpIXgTReVQCcGPdJze_B6vWZcaHq
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d3dbd cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=Cm05He8fsTNdmMj0co4A:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX5I6X05Uvw/Dq
 Q2NL6ulD2WPJ42BfvmTwUWRmXotEDS21rMj6fBLUu3lETyy5L9iTqbGQUwO9Pxy+CASb7hgDRiD
 KLqnt/RuU+7ArjwXDWs78A6Flw5w3q8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300036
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/24/2026 5:59 PM, Arnd Bergmann wrote:
> On Tue, Nov 24, 2026, at 13:06, Abhinav Parihar wrote:
>> Some platforms using fastrpc do not support DMA coherency on
>> HLOS. On such systems, explicit cache maintenance is
>> required to ensure data consistency for RPC argument buffers.
>>
>> Add cache maintenance for argument buffers when operating on
>> non-coherent platforms:
>> - Flush input buffers before invoking RPC to ensure CPU writes are
>>    visible to the DSP
>> - Invalidate output buffers after RPC completion to ensure DSP
>>    writes are visible to the CPU
>>
>> Introduce helper functions fastrpc_flush_args() and
>> fastrpc_inv_args() to perform the required dma-buf cache
>> operations. These are invoked only when the device is not marked
>> as DMA coherent.
>>
>> The coherency capability is determined using the "dma-coherent"
>> device tree property and stored per session context.
> The dma-mapping abstraction is meant to hide this from drivers,
> why does this driver need to know?

I added that check because I thought coherency varied across targets and 
wanted to avoid unnecessary operations
for IO coherent targets.

The data flow is that userspace allocates the dma-buf (system heap), 
FastRPC driver attaches and maps it for the HLOS SMMU,
and the resulting IOVA is passed to the DSP, which maps and accesses the 
buffer in its own address space. Goal is that inbufs
are updated in DDR before DSP reads them and outbufs cache lines are 
invalidated before HLOS reads the DSP results.

>> @@ -1078,6 +1086,54 @@ static int fastrpc_create_maps(struct
>> fastrpc_invoke_ctx *ctx)
>>   	return 0;
>>   }
>>
>> +static void fastrpc_flush_args(struct fastrpc_invoke_ctx *ctx)
>> +{
>> +	union fastrpc_remote_arg *rpra = ctx->rpra;
>> +	int i, inbufs;
>> +
>> +	inbufs = REMOTE_SCALARS_INBUFS(ctx->sc);
>> +
>> +	for (i = 0; i < ctx->nbufs; ++i) {
>> +		int raix = ctx->olaps[i].raix;
>> +		struct fastrpc_map *map = ctx->maps[raix];
>> +
>> +		if (raix + 1 > inbufs)
>> +			continue;
>> +		if (!map || !map->buf)
>> +			continue;
>> +
>> +		if (rpra[raix].buf.len && (ctx->olaps[i].mstart ||
>> ctx->olaps[i].do_cmo)) {
>> +			dma_buf_begin_cpu_access(map->buf, DMA_TO_DEVICE);
>> +			dma_buf_end_cpu_access(map->buf, DMA_TO_DEVICE);
>> +		}
>> +	}
>> +}
> This does not look like an appropriate interface: the driver
> should not have to worry about platform specific details
> of 'flush' or 'invalidate' and only access the data between
> 'begin' and 'end' here. E.g. if there is an iommu or swiotlb,
> the buffer may become inaccessible again after 'end'.
>
> Can you change this to have separate loops to manage
> ownership before and after the access?
>
>        Arnd

I was calling dma_buf_begin_cpu_access() and dma_buf_end_cpu_access() 
back-to-back to trigger cache maintenance.

Currently we are treating these calls as flush/invalidate primitives.
Since FastRPC passes the mapping to the DSP rather than accessing the 
buffer contents in the kernel, could you advise which
interface is appropriate for this case?


