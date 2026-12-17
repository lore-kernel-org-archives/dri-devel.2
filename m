Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9918606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:36:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=brar.si header.i=@brar.si header.a=rsa-sha256 header.s=resend header.b=lWLN2S5l;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=tNslpO8u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25063112C04;
	Fri, 18 Dec 2026 08:35:57 +0000 (UTC)
X-Greylist: delayed 858 seconds by postgrey-1.36 at gabe;
 Thu, 17 Dec 2026 15:15:06 UTC
Received: from e234-56.smtp-out.ap-northeast-1.amazonses.com
 (e234-56.smtp-out.ap-northeast-1.amazonses.com [23.251.234.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46273113188;
 Thu, 17 Dec 2026 15:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
 d=brar.si; t=1797519646;
 h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
 bh=Kf1XZFwiPABB7bnO+6bq2m3eeU2ibMJk3raaMMylnv4=;
 b=lWLN2S5l9kcomBY7kV72K/7CIMdPFJg+u5EPDx8bY7u9Pdu/dMNdwW+0z4PXaBki
 LRMS4mk0CsSpVchmQ90uBPofKVgI14aabP9nHH8NFyqAUKp8xT2EZMwq46LYlZL99CB
 hUdvwbEexz+TuQAmyg4EmuFI758VsKvPaLqjz6Io=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
 s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1797519646;
 h=In-Reply-To:Message-ID:References:From:To:Cc:Subject:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
 bh=Kf1XZFwiPABB7bnO+6bq2m3eeU2ibMJk3raaMMylnv4=;
 b=tNslpO8uYa+byhecsr4Vuhc0iVHYCLAPicVWCFZvI6KDQppGLtW56A6J2+BgFdHx
 XKl3doMj7TNlkYnvc5dESUAhRleVTlzDS5pBDefi3IUS9ZTltSplxlKYljdH4jD6sb0
 OsZUN1BbPbg2C44vY8ACN9G/ytAf5X2OVlDqV39w=
In-Reply-To: <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
Message-ID: <010601a284851ca0-db3cfd26-a476-4d3a-a8df-717ff9a36d19-000000@ap-northeast-1.amazonses.com>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
 <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
X-Pmail-ID: <1797519645337.62eae5177b6b@brar.si>
From: Ishu Brar <patches@brar.si>
To: konrad.dybcio@oss.qualcomm.com
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev, 
 jesszhan0024@gmail.com, sean@poorly.run, 
 marijn.suijten@somainline.org, maarten.lankhorst@linux.intel.com, 
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, 
 simona@ffwll.ch, robh@kernel.org, krzk+dt@kernel.org, 
 conor+dt@kernel.org, konradybcio@kernel.org, 
 akhilpo@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on
 Adreno 620
Content-Transfer-Encoding: quoted-printable
Date: Thu, 17 Dec 2026 15:00:45 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5YL5VvZ+qZ0e19wo5UdMspzrKjMAjMWs/SlfuwHJq77JVCQWpVGwyETo7FaXf+sztO4bYMxF6WHssrYHSY+K7X2T1EZhOskwm44pQQStdKG0Jdj3d5ybzIXFkMTcPBXllY63oWIrFhJN26LFqLzTuHiXuqj9UCHxIuFhxi7IM0GCfceBHtKocmWdFsR9dK9X:1.ap-northeast-1.TOS0vxEE3Ar6ai29fkp2i/jb+l2iigajCGeLfF7S3sk=:AmazonSES
X-SES-Outgoing: 2026.12.17-23.251.234.56
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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

On Thu, 17 Dec 2026 10:28:22 +0100, Konrad Dybcio wrote:
> On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
>> From: Ishu Brar <patches@brar.si>
>>=20
>> Unlike the rest of the A650 =
family, the A620 does not get its PDC set up
>> by AOP (the downstream =
devicetree has no pdc_in_aop for it). Without the
>> sequence, the RSC =
never acks the second power-up ("Unable to power on
>> the GPU RSC") and the device hangs.
>>=20
>> Program the sequence from =
the driver on A620. Like the downstream kgsl
>> driver, also program the =
VRM command when cmd-db has a vrm.soc
>> resource. Add adreno_is_a620() for=
 the selection.
>>=20
>> Signed-off-by: Ishu Brar <patches@brar.si>
>> ---
>
> The Sashiko comment claiming this write end up being inert on the
> RPMH side is intriguing..
>
> For a quick test, if you drop this commit, =
do you observe any
> change in behavior?
>
> Konrad


Tested both on next-20261215.

With this commit dropped, first GPU power-up=
 works, second one fails:

  adreno_gmu 3d6a000.gmu: [drm:a6xx_gmu_resume] =
*ERROR* Unable to power on the GPU RSC

and phone hangs after it, so =
sequence itself is needed.

Sashiko comment is only about VRM command, and =
I think it's right.
Enable mask stays 7, so 4th command is never sent. kgsl=
 does same, it
writes cmd3 for vrm.soc but leaves PDC_GPU_TCS1/3_CMD_ENABLE=
_BANK at 7,
I copied it as is. v1 of this patch had no VRM command at all =
and GPU
worked same.

I also tried mask 0xf when vrm.soc is there (0x43400 =
on this phone),=20
I can see any difference, GPU power cycles and system =
suspend/resume work
same as with 7.

Should i drop VRM command, or keep it =
with mask fixed?

Thanks,
Ishu Brar
