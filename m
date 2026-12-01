Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8502E606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 02:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KWXKNxTA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WxjOLsCM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9C5D10E3C5;
	Tue,  1 Dec 2026 02:08:51 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EB25E10E10E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 02:08:39 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B10XB7W1007944
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 02:08:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=; b=KWXKNxTAuxFjmgQJ
 pxXZBrBQ9svKXcfSMEHz3HLEP80BokbHKDF+TcTh/fMLSRhFmdwhY3B3fWJ/rDeh
 gH8MKuNlOw76XicFyTb7FTc8oimMLKqvIDHT4GPocmyHAeN4in6wlmIJ2CgpNU40
 QDpJFe2u2swQJn0BCmQPHyYFKsuGMHQsEfAKxy/p4sCPXjBsag9wX1rRpTDMW1Hh
 qam3afCez5NAHt6aEhQc5uM6hcPwf12QL6mOn/r+FE2FZXj8bqsNWoRbVuiX+sxj
 UGz3l6fDprw3ceEQ7DW3ITbR1CtFnl0R+QfrM0sNCOi6hkhZ/aB/I8v5IrVrBhUt
 5KDrXg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xykbgr-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 02:08:39 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3869865a304so12277019eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796090919; x=1796695719;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=;
 b=WxjOLsCM1eRjzNkJBdkqsLjW0zvs7m7C88sYudRZpIK8aYvTgpDQ2Owcg6F1sEnpA6
 P/M8ijM6rKAMudNtTnmN7anEeq/ozHCd2jXAM9jKQCGds9yeN9eVQz3Uhu/LV94h9M3t
 D4Q8/24CHxq4zjQ66t3e3khXlt7RrR0vHCbWAu1+dR8PYkkc5ZcnOYu+Z0l7cvHVg2JB
 f3QhnJXGg10kjzdm8VjoXISDUldSayWiVzNc4iAJs77Nq/6JZLRB1PYAMSNWjfWitYe9
 HuSbx9iwO5hSP4GzuiQUtuDgLr8AkLCbOh9PHK7vvIuGjuTFQ5kqi/dkQb5c2ZcOw3mW
 pT7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090919; x=1796695719;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Wm/2boCu2PFkkRWWMC8vnPWnI+lRazYMfviEhxAkk90=;
 b=okn0egGNSa+cieLBNB0FKt7rKiyJzTj7juMnXQwl9v2ZVx7IitJMBtPPRbJtpkhcvM
 INkmy6M1KSK/B4UsjUpLW+yCti4ckmnziynG+02G74xZP1n0nc7JX0u48dcmAnusZYQ4
 dyDlgxCz9ub3pbX7fUSdZPjNj5BL2n1XsSNXt4ecx5KO588Ro7NvAyrHzqC1ACYlaPvF
 8zdxqDFquv0B6ufROOdpepGmyPcz+V6eZEJQOZ5xQsouEflwDe/9jBKVIrs2ZWA37QYR
 UGw8id4vVJ869YQxtcA6lb9jSFGhnlZAZpPJnSun9dW3xVVXJwpKjjUWAFexQSpUALYK
 XqSw==
X-Forwarded-Encrypted: i=1;
 AL+hErF6VwlXrRGdMOZumdHLjxN0NNifzKlnsp6DCs9YQNVbokxfthgfbAvlkwnHaC39WWx3dGjaC39ElTE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8jPiCuuxn+E5Sm/f5dhgIayDitBvDv7VMNjbq27da4cFwo+aFv
 ACg+q4hhwjkTPDXI/YGjCmUYixndlUO9LLxBJ4upbXQJpvy4qYCzw1cVutw5K8A462RjU3SAARX
 +olQNX3aR/Qv3CR6bmI0XhATR26qvzWq+ngQYp6McUJEFxlwZvWQJXSswPxC4H3lOldFWzIP7vB
 xnkPM=
X-Gm-Gg: AZFdTZfEccqqLw604sggVWDgAwhmI5DVZ+6oZsVPiYnioTEfTJRtTHVvdX2Dsz9tqqu
 qskbBICBm9zEzgcwp71hjjM5BQaKZVbSk3hYy0w9H+Kh1FLGXvvWHv4I6Ftmn0oMOHBQHNbnWYm
 VY9ig83GRcaTd8Bm2tCO/Gl8dHZdgafP10QUZ8sXAwWROB+Eu/34zgT3Q00j4MUFxdUKW12/ZKX
 4Q11Sr7RV5+ZocQ0x/67gZ1YeJ1GwnezmvS7nJsE8TM+rTfN46thDEAibZHIubDKlU78ATj2oLF
 9627OHvWAnBVBWuz4ssjXeVvy2/hQhawAxLoCzS6m7OwcqWs1dPBDA27wBnVNVmJsGVJBFlAnT+
 8AK21bhmKhamhPcUFp0aaPSL1qzhg/QGxsqDMyfiBFg28ItMJpnnv/CIBbS1fqgg/e1NGMhAUF/
 MXn1RBBmn/IoX0WX1rpWJTZTk=
X-Received: by 2002:a05:693c:8604:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-386b3e6e883mr21772536eec.26.1796090918486; 
 Mon, 30 Nov 2026 18:08:38 -0800 (PST)
X-Received: by 2002:a05:693c:8604:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-386b3e6e883mr21772512eec.26.1796090917963; 
 Mon, 30 Nov 2026 18:08:37 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386f6651e2asm30017945eec.27.2026.11.30.18.08.37
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 18:08:37 -0800 (PST)
Message-ID: <7c07a388-c58e-4d8e-8291-31b462d84d00@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:08:36 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] accel/qaic: drain the control workqueue before the
 device is freed
To: Yaohan Li <shunsheng1218@gmail.com>, ogabbay@kernel.org
Cc: carl.vanderlip@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 jacek.lawrynowicz@linux.intel.com
References: <20261118072448.1259909-1-shunsheng1218@gmail.com>
 <20261119022919.1493567-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261119022919.1493567-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX9fg/rt4vqxZM
 aSFScxi4U2qUxx1mSMoaPRhujDQzTfT5Vep0hiIaE6oqnWAB0uPyIk7VFUeI7gITgUXsmxBipT0
 PA6XUDYe0/B4Js/KTDYprMTgmF9iBLW9zmJwutlJPJd4s0NuXipcgHU5jHYS8OKg5kr8IPulLGb
 GUNKUgDaQdYRzOg2zrlx04WDc0ycpq4aGTh7UvtmgPW9LozosMGvVJw9HuUOtvflmws6ws1hGLy
 3hsOu0h1DiiN+nS62UxBUGU8xXjjEN8Fw/hecXc9GZPIXxdHFU1Sp3zz/5YUOgkbUs7WMO2T2Jb
 UAxdV45bz81GlnH+4tPmUBdqbM/VVXv6dpt8wmBCmGZbEXu0rbxJXBqcq+dozCAXaRtUa+ORU34
 DWoncP5ViF2wQaO07hNg/lyJYpFaH95yj4o3CpY/IN8YRX802cmUgnHYi2BvxJ3wMKqTSMlyIiv
 vR7gihGmqFLAhTk82rw==
X-Proofpoint-ORIG-GUID: 98uEntDBRl3163VJGlzVAey_XmAIVL8P
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0e2c27 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=4-cyVghr8-U9VK_0:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=9K5WRLFAe3GqWrLAY9UA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfXwMwd5C0pzuQ3
 NZMXS/Taflopo9oHf+yxET/U294/s55D8aAQIhjSlmM3MX4txbny/WqtvE9RFphQJYWAJnOb7y3
 0iXTjaxOSPzAc4cxVQa2JBeCx4zV1vI=
X-Proofpoint-GUID: 98uEntDBRl3163VJGlzVAey_XmAIVL8P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010008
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/18/2026 7:29 PM, Yaohan Li wrote:
> qaic_pci_remove() tears the MHI controller down and destroys the DRM
> device, but nothing drains qdev->cntl_wq.  qdev itself is allocated with
> devm_kzalloc_flex() and is freed as soon as the PCI device is unbound,
> while cntl_wq is a DRM-managed resource that survives until the last
> open file drops its reference to the DRM device.
> 
> resp_work is queued from qaic_mhi_dl_xfer_cb() and resp_worker()
> dereferences qdev, so a work item that is still queued, or still
> running, when the driver instance goes away touches freed memory.
> 
> mhi_power_down() moves the controller to the shutdown state, disables
> the interrupt and flushes the state worker that destroys the channel
> devices, and mhi_unregister_controller() removes the controller, so no
> data event can reach qaic_mhi_dl_xfer_cb() once
> qaic_mhi_free_controller() has returned.  Flushing the workqueue after
> it therefore covers every work item that can still be queued.
> 
> Fixes: 22ec9a3b73dd ("accel/qaic: Leverage DRM managed APIs to release resources")
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
> 
> ---
> Prepared against v7.4-rc1-1969-g666539eecdf4.
> 
> Compile tested only: arm64, aarch64-linux-gnu-gcc 11.4, CONFIG_DRM_ACCEL=y and
> CONFIG_DRM_ACCEL_QAIC=m.  No hardware was available, so the removal path was
> not exercised and no race injection was run.
> 
> AI assistance: prepared with Claude (Anthropic) as a coding assistant; the
> author reviewed the reasoning and takes responsibility for the content.
> 
> Changes in v2:
>   - Correct Fixes: to 22ec9a3b73dd, the commit that moved the device release
>     to DRM managed resources.  No code change.
> ---
>   drivers/accel/qaic/qaic_drv.c | 9 +++++++++
>   1 file changed, 9 insertions(+)
> 
> diff --git a/drivers/accel/qaic/qaic_drv.c b/drivers/accel/qaic/qaic_drv.c
> index 90c0d31e414a..c4c3f450e67b 100644
> --- a/drivers/accel/qaic/qaic_drv.c
> +++ b/drivers/accel/qaic/qaic_drv.c
> @@ -625,6 +625,15 @@ static void qaic_pci_remove(struct pci_dev *pdev)
>   
>   	qaic_dev_reset_clean_local_state(qdev);
>   	qaic_mhi_free_controller(qdev->mhi_cntrl, link_up);
> +
> +	/*
> +	 * The control channel is gone, so nothing can queue resp_work any
> +	 * more.  Drain it before qdev is freed: the workqueue belongs to the
> +	 * DRM device and may outlive this driver instance, and resp_worker()
> +	 * dereferences qdev.
> +	 */
> +	flush_workqueue(qdev->cntl_wq);
> +
>   	qaic_destroy_drm_device(qdev, QAIC_NO_PARTITION);
>   }
>   


It seems like this should belong in the MHI channel remove.

Also, why is the cntl_wq unique in this regard?
