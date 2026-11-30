Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB19606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 18:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=fX8+gXmy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7081710E074;
	Mon, 30 Nov 2026 18:06:49 +0000 (UTC)
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com
 [209.85.222.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63D0710E21A
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 18:06:43 +0000 (UTC)
Received: by mail-qk1-f180.google.com with SMTP id
 af79cd13be357-9495d543b91so652031485a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 10:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062002; cv=none;
 d=google.com; s=arc-20260327;
 b=XiAL5XswJFJjwgFj548bglTnzUWkyzW2XASHIPxj6bmyq35Jq6s7x9aOiZxzAGop5y
 7sOG2o6q5ztBvUjsfYSAliQBQ3kLuAs8msWN3PG3co8RgRsuGdy8ohTc3Kplf+6ceg+d
 ASr2q/0m3tsR2YFcAEv0/9Zm5bx6q0OIzUEaVyHBIY0rJ+5RWM8aTyZkaFNBftP4Enlj
 /lQ87zC1OPpSyCNpDjdzeW9JPJZ7VG4CZzudTN4l4gjJ/GJK/kq42awzy19h3ZUQ9U7o
 VTtgoOg1N6z/2V07SomwIXQXMqtZ+E3Cv0f49os5/USpb240Rg6BByls/oclxJlTP2sI
 sjhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
 fh=Nm1iZKnSr+ULiLpZckyljJzFk+izLujfAPmuX5DvkqI=;
 b=h4gNg4Lvqil9VgeVkjLZKLB0XYnOvb0/2EAtxjyqj4ZIha0/pQ1wrSEv7qIAk4JYy8
 Vctci1KbZiDZ29cVdIOeQFLiaRqGyaNB/WEiPbMTEW5p2HuxOAQy18he4eLiOMqBbgSA
 o/5iu5/zB4kzoDaogwTorwXaOiftRnCKJS8doEuTpxuTsN0T6BEPp7hsvIAD0X77p0V8
 lWkUJtftK4anUXvtaW/PA+YTiyYuIO07f13w994YfuujeilB7jCNYN2p3Skv5qsx8ct6
 fJhj6ijgt1oHT4IGYi+6Nj/fjEcDaby1cIdh/KehCc3NcGsh86Ut9xXdKuKlijNDkbnT
 UQKQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tomeuvizoso.net; s=google; t=1796062002; x=1796666802;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
 b=fX8+gXmy41mJU2kk0HHE9Z7Cq1EEFryIPduCXAnXvRdmQEzY/KJE7rZ9vpFYOv4bbR
 ICgFdB/2BoLbZCDjOV9n2sX0pxhfr8PjYIXemr3YxRU5B1C/tU6CtlYI+lGCYATw8J21
 efJmJweukc8w4Z+uQifIxqn7jtlRjnaWuigHcb+RgmBwUl638vGAtMlJ/pUQ/Ny62AQK
 s1NVuvAHuQddKWioA14sKy/FVKtCTzYeUgzds6NPlZ5ghiGZL4zLwF+wsrhNjgdVSCIJ
 h68d6VI/ifTj8nJET459VuXmYVJ9YPBCT5CE8hrvPJNKWj/fT25mG1Q2MTfkk3kgVLbO
 3DxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796062002; x=1796666802;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
 b=GM17JtYJ33qwlVNiV1tTh2Cxe7UdbdF2iY0K8Y4mcmVYyk4NuCPtzJJOjtiSei/+oN
 ayr501ODj7eykHYEjgHs31CWV9aJ0OMs2G/QXIvPAQswAUdZ4WuIRpD6X9rEoUjjsUnx
 Rz7o0RULNlUgWEM3MBOGDPxMp635pUY98jj16QVHgT5o6mgzxj6JDbNBnJ+sKe9ODzal
 D5tjEuN0/k/4ssQaV5PLOK6aSKRBXJLv+U4fRszBgi90stqn1w9T3JWoy1foPP80wXTT
 HQIl5KdZFbjHqj8RN9wb4W+g2yJZe2fJybyPA1bZX+grvksd3l5uq+4JdClVkSvFLLN/
 IxbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEu5VokYgl0SEMklfMQ3wpVee2i54VedCxQWV5IU9D5Xx41+YtlMsLib9iosHzgL4qdUsDzf1m/KTE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8SDqWg/NHOwuir/Xl7qVLnZ22kcfaFCB3RJa0tSTitywWsY+BF
 8bTPJqJK4wIe+rRNmTfPTI/opRYI7NGIOjXYIgtDWlK/YD2Dc8d44aFgzkwsehPBM/L/I0ARF/3
 Idnepckso32M6yGPwoPrC55ib1PhlLlx1hJoxasnJ7g==
X-Gm-Gg: AZFdTZeHEF33LL9WmixhD6jDoa0DAj+kPgpBI6H45BqymL4uQWRmRm8FRdr8MvzQnYm
 yPZPA8BqGclqDZprkTIMOO88XYoi0rpJstBDiBOMRFcRNNxwIgKafN0z5hGMTbRvPZozV/pih0+
 yGjIBMOqVCSk+bxSmh5SBT0NNg3J8UT0gxOD9IVrn1Tk84rUbNoYjfo78wLnSjFvTPbHCQn0XL3
 saUPqNZrMljiLd7EECtXLuZ0PcJ1mMtnkvu4I1CxHtv/tlZBrxxtl4tDQPVB+jbtxEo+A6eKK0D
 OmCBaygxV7MQdu6OtVEgqdYC1V3ltiFE9T7SWXoYZn8gq4h63N50uVY3aGaJ2kt+eZLia4+Dm+q
 dYi4Z0jc8cUjQXeK4R57YQbCuvejH7o5mIk1MCqe6YDmY40zac3vl9CKwzqaQqd2cDZnO+pvGxm
 /s79hyNtxzhD25qZQwy9p4tQ==
X-Received: by 2002:a05:620a:a012:b0:949:e60b:e0ea with SMTP id
 af79cd13be357-949e60be137mr3875570885a.16.1796062002115; Mon, 30 Nov 2026
 10:06:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
 <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
In-Reply-To: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Mon, 30 Nov 2026 19:06:30 +0100
X-Gm-Features: Aa3M54p_ldsE3kQ2GLnW5mVGwpYoX5ScTGRfSB3iXSALF0lxrxcEKkHoWMpbFmk
Message-ID: <CAPsqS2SbdJS7KZ8RNrJMASdHGpbe-=8M6imGjJLoofKszvjeaw@mail.gmail.com>
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
 andersson@kernel.org, 
 krzk@kernel.org, rob.clark@oss.qualcomm.com, jgg@ziepe.ca, 
 lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com, sandheep@qti.qualcomm.com, 
 Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>, 
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>, 
 Ekansh Gupta <ekangupt@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ekansh,

On Mon, Nov 30, 2026 at 10:17=E2=80=AFAM Ekansh Gupta
<ekansh.gupta@oss.qualcomm.com> wrote:
>
> On 06-11-2026 14:41, Tomeu Vizoso wrote:
> > On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualco=
mm.com> wrote:
> >> User space
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> - FastRPC library: https://github.com/qualcomm/fastrpc
> >>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/stagi=
ng)
> >> - QAIC compiler:   https://github.com/qualcomm/QAIC
> >
> > Hi Ekansh,
> >
> > I'm still confused on how userspace gets to execute its compute kernels
> > with this uAPI. Let's say I have a compiler and have compiled a functio=
n
> > that reads some values from a buffer and writes to another buffer. Coul=
d
> > you explain to me how should I use the uAPI so this kernel executes and
> > I get the expected results in the buffers?
> >
> > Regards,
> >
> > Tomeu
>
> The driver doesn't take machine code directly. It carries FastRPC calls
> to a Hexagon process on the DSP.
>
> 1. Open the accel node (find the right one with the DSP-name query).
> 2. Create a DSP process with
> 3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
> containing your function).

Thanks. It looks like 2 got cut off, and I would need some help to
understand 3: who loads the shared object, and through which ioctl?

Do you think you could write something like the below for QDA, with
every ioctl a client issues? That would help me understand how the
pieces fit together.

---- ioctl usage in Thames (proposed driver for TI's C7x DSP)  ---
code   =3D BO_CREATE(EXECUTABLE);
params =3D BO_CREATE();
in     =3D BO_CREATE();
out    =3D BO_CREATE();

BO_BIND(code,   VA_CODE);        /* addresses the client chooses */
BO_BIND(params, VA_PARAMS);
BO_BIND(in,     VA_IN);
BO_BIND(out,    VA_OUT);

mmap and write: machine code      -> code
                { VA_IN, VA_OUT } -> params
                values            -> in

job =3D JOB_CREATE(code, params);

/* the DSP calls VA_CODE(VA_PARAMS); returns without waiting */
JOB_SUBMIT(job, reads =3D in, writes =3D out);

BO_PREP(out);                    /* waits for the job's fence */
read results from out
---- end of pseudocode ---

> 4. Allocate input/output buffers with GEM_CREATE (mmap them via
> GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
> 5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
> module, sc encoding the method and argument counts, and one (GEM handle,
> offset, length) entry per buffer argument. The DSP reads and writes the
> buffers in place, and the call returns when the DSP replies.
>
> So your compiled function runs on the DSP via the module-loading flow
> and the QAIC-generated stubs.
>
> Srini is working on opening up a minimal example that can be built with
> complete open-source tools.

Sounds interesting as well, thanks.

Regards,

Tomeu
