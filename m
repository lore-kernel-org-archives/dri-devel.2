Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094AC606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 09:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NrBuIb22;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2kjlX34
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5FDF4112E7B;
	Thu, 17 Dec 2026 09:28:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F6A510EAF4
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:39 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7cT6N508762
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=; b=NrBuIb22Zv14dk41
 WxGw336Wmt+l/cENy3m6nU4iWNdmXr91zlC1KptCXhy9bHOH9cI3r4trhAqaPBg9
 jazIWKpeGfGkQ9VAedkJzy4vOXYA/AW1kDH53g5LTcFitEo/b7izjmQqviV+kyaX
 Qwxdd6gv4dI/2dJQvU+MoXBoZOzC+HAZ33poAwvsH2eFrINF3UG4Ie+E/aQx9oid
 rR3Gzcd8iY3RVwEP/utYHXlMxpYWSccX9zyvS5urMTjlQA3ewy/ujiquWlcj1GXT
 uzD+4q5O1rQDBL5zcktP79DFWaF2kPKLkbnSXcq0zdkl0PABzxvukC+gGSrLuBJL
 jvZz0A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com
 [209.85.214.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn2x5p-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 09:28:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id
 d9443c01a7336-2f20fbb4420so7074295ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 01:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797499718; x=1798104518;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
 b=V2kjlX34ncJrwGDhTRo6Doei3cgNh0KSNikgeVMca6JfFTjaMWT0gz2IBl36LAbYnt
 iZ0VvQPxHkNi335phFtNcIxH2x/2gqlLxG/Vyd+PRXkN28ywMYq7wqOb9CYnrLApMFi4
 OeiZTv2eS/9Nw2P4q8HKiJHTHRtxszNPx0hUI9ke5FgttFpebcXD4qKWwCsrCebhSkAu
 WhQH1EtaCf3MWR8jTjxbawadE6+4VV0DvUitVA/PNBIg5W09ANVl0NaHBRnKR0vKBfbj
 C55D+mLEb+bs8nEaP4nh1sFffmICqL/1IYdayjpT9Nvqhp4p39+ui1cI5UJkJExunkwY
 F9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797499718; x=1798104518;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rfBwxm3x944lxmWWSR9HTRKxGLJWR/4fJ3vbo1fJZCg=;
 b=19s3v+zq5k2VKmc56ibzIrTeJF57mg0wiWE8J0p4OfVI5Exudy0WHmdU7CSAKSD6w4
 UjLCKpsF9UF58GN6SR57ub2P1dzMFt35V2i0SeuXVo9dNgR55NkMziITXo+6YQ5B89Ns
 wow8RqVZ8bOmaZFr0oduwWzRxif/vigV3JMlQF9qUaoM+84cavp6MSae0qvignTfq5Gd
 XsOF7vcjO8lHaFQLCIDlWHnp8ksiUwDu+TcaqeyoVgBAi5s86bSUpliKOv+DTtnamJcz
 qcjmRThP09OthGkunWkTp0oM2uJkXA7qLVcocKPpZYsfhkpL8YkGZ7ZYyYCwnhFH3NiK
 lqMw==
X-Forwarded-Encrypted: i=1;
 AL+hErFLsrV1rNQVKaBUueosBMBqfnTxQ0JKgUYBuQKsv3P3mluJWHLDrGkoOhHIZgWr3tETvgV7TQiey9U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH43G0M/bfO8s2b1w8VDtCNCt6kyjL7wDtd0BZd9TMNT1erec0G
 72OOIyXG4nWDMX3xN+Beaxllw+eIZEG0BnVo2f4DZxYBT1gX6MZrRsrTrS3VEf6ZcJwo/J8Hcg7
 l9xa0C5M/4sB0Njo79ynHRBzm1DLznXyuX3VPY1huEndtr5QK9DZBM3OOK42fFdcNpQ/Iaig=
X-Gm-Gg: AZFdTZdD6nPXKXXVjzHYZCOjw3X4VpFpRm9PA5W1PDKV89aytFjDA2Zor08hnxE4liT
 y2c3y+jKbfbNzE/wNHNqZdC063zE596qoSG6+X308f05GbG6Ml2F5hFmA5D6Yv0p6psFuUgzUfA
 qNhswmFhdDhqlymOahsIguQTo7Dahf4CHKWSvrIqf//8UdWyROXaI29qjuwix/CDVG13Hu8ZrJe
 IiwYuV0GQk5es2BytYc+ARDRHx3zg45DmO4KgzP0qlt/SttF8xf2W0yZGb50p0Uoe7Pub5vrAvy
 6sAmyjx9wjpZ/XhsFd7UokkMfqcnhnBnvg72IIB4cO2r3OD5vxLPG5DcKC2/Tx32phTkWwYRGW6
 Qbor0SlGTNov0cEAWFkbUeBI02iLT2wtbuRF7m3tCaO8gdSofxOfw5qGGdLZ76sojSaO0mo2/fj
 yRep8VCpAm8jk=
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id
 d9443c01a7336-2f548691da0mr9225855ad.0.1797499717812; 
 Thu, 17 Dec 2026 01:28:37 -0800 (PST)
X-Received: by 2002:a17:902:d2cb:b0:2f5:3b47:af04 with SMTP id
 d9443c01a7336-2f548691da0mr9225595ad.0.1797499717286; 
 Thu, 17 Dec 2026 01:28:37 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509cc439bsm71619465ad.57.2026.12.17.01.28.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 17 Dec 2026 01:28:36 -0800 (PST)
Message-ID: <d4305c06-cfbe-4d07-8bd4-729068e28272@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:58:33 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: Set .owner = THIS_MODULE in fastrpc_fops
To: Ian Rogers <irogers@google.com>, Srinivas Kandagatla <srini@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
References: <20261206172023.3905134-1-irogers@google.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261206172023.3905134-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3s960UWgewidi17rcGH-cJC0d2--aIJq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX3KH5ACkwLSF/
 YYzBeNGuCR0mPnaaCp3SiQzfmyHrGv/3ZhlO9S/QgwnoPFLl/TkSnemD67Ao+gTMgNd82aypt4b
 +1CbrrJPhI+rnMfMmUF4kU9cNR3e5lBl3uCmF7d0JmJFzVIKuzna5pyCKqNb03XnN0EQvCwBLcI
 6vFABjeGS4MTJ6NTYtv0MNjGmx4tQQPu3yNsYl+N/jr1y5tSOzdYexOJYQ6wEOJwnaWX2Lx5N2O
 38fbc2IMQMFSQjUIFcye+IKtG0pnxybhX/7gnx6LMDiCiZaiKiiKCqxw5SRHqu8DpoYOdtAm+Ad
 QqmTo1o7+hcBcUkCz0AgzbrsM3xKskDJe6EQ0dWFNkIgOXti45rEAOUZQ5m4aBqwPJhaoMq/Lxz
 4VvpVkuWQEv6JHovnYtYB5DV6zDIF01tfo9fkXgDTgTaiGfL1cl0PSKQNO6eeoHyjZjtboUgm+5
 x1JW/ba1Y7rG5nb1srQ==
X-Proofpoint-GUID: 3s960UWgewidi17rcGH-cJC0d2--aIJq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX5uP7mXtEhFII
 49gLFC/rGueBSdYmIHN4xH895CaaDbKI05XTbDQLF1BzP3l1KHrtK+2d16RdJCWmmE9ZN/0LEEA
 ufODNTKqx+nCtf86xFhE+6xOykmAs+g=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23ab46 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=1XWaLZrsAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=akwxxA4v-xpWGCnE0pEA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037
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

On 06-12-2026 22:50, Ian Rogers wrote:
> fastrpc_device_register() registers /dev/fastrpc-* character devices via
> misc_register() using fastrpc_fops. When userspace opens a miscdevice,
> misc_open() calls fops_get(iter->fops), which runs
> try_module_get(fops->owner) to prevent the owning module from being
> unloaded while file descriptors remain open.
> 
> Because fastrpc_fops omits .owner, try_module_get(NULL) silently
> succeeds without taking a module reference. Although
> fastrpc_device_open() takes a reference on fastrpc_channel_ctx, nothing
> pins fastrpc.ko itself, so rmmod fastrpc can unbind the rpmsg driver and
> unload the module while userspace still holds open file descriptors. Any
> subsequent ioctl() or release() on those descriptors then jumps into
> unmapped module text.
> 
> Set .owner = THIS_MODULE in fastrpc_fops so the core miscdevice open
> path pins the module while any /dev/fastrpc-* fd is open.
> 
> Fixes: f6f9279f2bf0 ("misc: fastrpc: Add Qualcomm fastrpc basic driver model")
> Signed-off-by: Ian Rogers <irogers@google.com>

nit: Cc: stable@vger.kernel.org
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
