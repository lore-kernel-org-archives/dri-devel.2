Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC9F606A322
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMKpce/y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95A7210FFD7;
	Wed,  2 Dec 2026 09:30:31 +0000 (UTC)
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com
 [209.85.208.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 67E3D10F9DB
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 15:11:41 +0000 (UTC)
Received: by mail-lj1-f176.google.com with SMTP id
 38308e7fff4ca-3ae85add4ceso87613251fa.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 07:11:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796137899; cv=none;
 d=google.com; s=arc-20260327;
 b=mJ/SHB6kKgpvtPe+CR7NZKCKKK9XA+On77PBN74F5YXF2+Emho3XRnMj+0yL/JMM/k
 ch7kDZLWMpuY60xjz4NgyFKlQ86Pn2N5eGSgojhpNIbHyENR1tb8iejdFTbRaffa2EdW
 UO6/6fFYj5B0P/zJYuvCjVq17IOIICI0NNJ0jHm+IOZ4SGxri8pItyu7uesPyuQeIP/4
 FPpulPQLkebakIAybTsyHf7Uk9Y7upDFTKPqWQlauAktHj7MWMNmgxtVEe/7/aX7zliw
 Ozx381qtvPd/scaD1ZqKCv8abIkhwoZETBDr5uM6UE4V2uE1zyihfsdvMFKZBGXX5d9p
 oy5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=c6tXJz2UfFNZk0wJs2P4qaU2gB1oBD2dKGtpp/UPb6I=;
 fh=BMfAMEEnkgybaoi5zUisN2TpmdEWg7DQByOLRp719pA=;
 b=sTcTNz+fbapqo8KvNxD3rsP/nxu2B8I2Flful8JXKXwpF15efmcSdAbTHEjKMv/amr
 VEaLJ6SZ3eebOwCl4XxmkjqGk7MiCFXLueY41iRNZsA6e8KXLLKcZOF8YAjXPgy2KzW2
 NKdUIBs+uUi/wISjkDccXhpadqR+dkGD8Xv7MzbClCOxNI9bt/BC8kyQ8olvvk0nzg4n
 qOZTHS2dnTOVEvgNejrRQknUVOKvIVobSqmJRXeRXYUMUunL2Lj+sedyNytBp9lStcAH
 Cpxk+gpBdBezmWweYJrsak47amkm6deJ7BYvgC7J6JWgu6XA/v2mRn6ryokW56OTgIHr
 mjvQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137899; x=1796742699; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=c6tXJz2UfFNZk0wJs2P4qaU2gB1oBD2dKGtpp/UPb6I=;
 b=LMKpce/ya9C8iPOVOIHdqK6rr4e0UU+mhHKmTbuxANg9HL47lhoQGzYj0CWsJYkFwN
 aSEOcOdy7O1gKnPY8V/zsMbs71VFkwAerGsuQjHb3naUpET00qiJZBxKuTlDdcHoy+6t
 ACYInS27O4++9ACTXHsa7rxo0bZ1SoJxeVkdWfVOINGptfH7wHQMjOVISh88rjYcu04O
 C4bvOaB4oO9JwIGN26veJFsaepVGwYliqhuZ+m0ay/O5YNLBIGbI1NArjvycedXmL23S
 1W/cYvY9GTOA4/Eo81ox786vexL6X9+1N71HTaHXshMdBcGRWegiWJNXvQa5J40wg9Dr
 t5AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137899; x=1796742699;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=c6tXJz2UfFNZk0wJs2P4qaU2gB1oBD2dKGtpp/UPb6I=;
 b=0Ymh3j+x/UHwOI8JXXRiHuNJoQV8jvprCKGqyVFiB94z60u3stJmgQNMH7z9QBU2Zj
 kB+8tBl2QZ5kz8RbD8UOaD6qDKXAkxzSJ4XjCCq1Htr+evMgLtFFU+G21kr+ZEKTF7Rp
 QaagM0digIgtzRTkpD3ihfrCIcoFFHdol93qKqIl9D/zdqE45VM4rlpCIXyc5eCEV7We
 CJ1yCyoahaULFLliHCaTeoa47HQr712oYP3jK5dx73nAI26j7KibURlEWbEgcwcThMJX
 mOmIep1YtZXPwpuuBNcjypTlhc9SVt2KZQ7tzIN/sDM5mIhrNvNmylz/eY2UqzXjlm84
 qUXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE6FZ0M/fJestuZRwSyXQAYUxGwSsq6yGcNFEiwLwsqYHZUQFbn5esGYqjr94myn+vRDNkdYCmfEtE=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9XFtEBwm+QHn7zmmvK9tye+WDEoRGQnIFO4kNuV8wDinToZ02O
 JUOCIHUj5srHU63jhCBWRgGrA2c8AVFUrUQOOT+RlpU/FeMFakFP5WfttgChkQBA8YQX+OaQWL8
 2ukYKImW/hZvx59y/cLhGiN/6tU+tizc=
X-Gm-Gg: AZFdTZft3oDpx1Hbq4cjjOw0+h96zJc3V2KMetrj5Iyl6AAO54edZe7DKZI+TQglvZK
 oZgJm27xuyHMuWDHnO6wSfm4/S5vnzuDNs4QjSCp19q9vXQ7SZDTG1CFEoJufSOYXIfkc3PhXoz
 RF0ImgR84JuD32MJ/B9cvMiCw9MwrwGZtRU9iNxi9KIhaAW/v1e6NcEW+7hLXdPwW2wZp5BOEmW
 4KXx/+oH57H4NBrr+HvPjoEoicnJSJqyfjjkyFAMekGSzKiN2HVSI2t4l0bu7b+wRFndlf+IisX
 3Eu/HDJ4IUjGB7UoFE6bpIMdddjUVKGIIvEEyYVKiOCLwtVajYRzg1kvvy+3ZrNnmZ65zZLV3lY
 geBXAcP+GsFZbdAyKLf63rqBFFTaVI8eGPTIJSe8+LFTmff/Z41DX06bF+QEydOaA+BhcN98PpR
 57oFi8Pgi6pPcr/i5xT/8eKBgZNupiiR2HYm8VHQLMFn7fmvJS4HQLAC22lOkxAPlKVSGcpBnPb
 QnLj1tjHySrBQId9/uac2lbk6q3kM/orhSB
X-Received: by 2002:a05:6512:3f03:b0:5c0:3996:4cef with SMTP id
 2adb3069b0e04-5c1bc80748cmr11193987e87.19.1796137898854; Tue, 01 Dec 2026
 07:11:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Beri Levi <berilevi@gmail.com>
Date: Tue, 1 Dec 2026 15:11:27 +0000
X-Gm-Features: Aa3M54oDKcoqiZjMUdhfluAqR25ENowV1AJXnA521dyezRZPGsfPKDu4bkJdZhE
Message-ID: <CAMCLCh2C8yueZiXTQPFyH=rZ3n4=DEa02-HMAAP1ZZP1fAs4=g@mail.gmail.com>
Subject: Re: [PATCH v2] misc: fastrpc: fix fastrpc_user leak on abnormal
 process exit
To: rene@renesp.com.br
Cc: srini@kernel.org, ekansh.gupta@oss.qualcomm.com, anandu.e@oss.qualcomm.com,
 gregkh@linuxfoundation.org, arnd@arndb.de, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Content-Type: multipart/alternative; boundary="0000000000006dccf6066193f13c"
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000006dccf6066193f13c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ren=C3=AA,

We independently hit and debugged this exact circular kref leak (introduced
by e85eb5feca8e) on a Snapdragon X Plus (x1p42100 / Purwa, Lenovo
IdeaCentre Mini 01Q8X10) running 7.3.0-38-qcom-x1e while stressing the
Hexagon v73 CDSP with multi-session llama.cpp NPU workloads.

Before applying the fix:
- Whenever a process aborted (SIGABRT/SIGKILL) while holding large
  FASTRPC_IOCTL_MEM_MAP DMA-buf mappings and an interrupted invoke
  (-ERESTARTSYS) left on fl->pending, fastrpc_user_free() never ran.
- ~10 GiB of system RAM remained permanently pinned after process exit,
  and the recycled compute-cb SMMU context bank stayed permanently
  exhausted (all subsequent FASTRPC_IOCTL_MEM_MAP calls failed with
  -ENOMEM until reboot).

After draining fl->pending in fastrpc_device_release() (and moving
fastrpc_session_free(fl->cctx, fl->sctx) into fastrpc_user_free() so the
SMMU context bank is not recycled until fl->maps are actually unmapped):
- Repeated intentional aborts leaked 0.0 GiB of RAM and left compute-cb
  SMMU IOVA completely clean; subsequent HTP0 runs succeeded immediately.

One review note to double-check on v2:
- If an in-flight DSP response is still pending when
fastrpc_device_release()
  returns (holding the last kref on fl until the rpmsg callback/workqueue
  finishes), keeping fastrpc_session_free(cctx, fl->sctx) in
  fastrpc_device_release() can recycle the compute-cb SMMU context bank
  before fastrpc_user_free() unmaps fl->maps. Moving fastrpc_session_free()
  into fastrpc_user_free() (after fl->maps are put) closes that window too.

Thanks for fixing this!

--0000000000006dccf6066193f13c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Ren=C3=AA,<br><br>We independently hit and debugged thi=
s exact circular kref leak (introduced<br>by e85eb5feca8e) on a Snapdragon =
X Plus (x1p42100 / Purwa, Lenovo<br>IdeaCentre Mini 01Q8X10) running 7.3.0-=
38-qcom-x1e while stressing the<br>Hexagon v73 CDSP with multi-session llam=
a.cpp NPU workloads.<br><br>Before applying the fix:<br>- Whenever a proces=
s aborted (SIGABRT/SIGKILL) while holding large<br>=C2=A0 FASTRPC_IOCTL_MEM=
_MAP DMA-buf mappings and an interrupted invoke<br>=C2=A0 (-ERESTARTSYS) le=
ft on fl-&gt;pending, fastrpc_user_free() never ran.<br>- ~10 GiB of system=
 RAM remained permanently pinned after process exit,<br>=C2=A0 and the recy=
cled compute-cb SMMU context bank stayed permanently<br>=C2=A0 exhausted (a=
ll subsequent FASTRPC_IOCTL_MEM_MAP calls failed with<br>=C2=A0 -ENOMEM unt=
il reboot).<br><br>After draining fl-&gt;pending in fastrpc_device_release(=
) (and moving<br>fastrpc_session_free(fl-&gt;cctx, fl-&gt;sctx) into fastrp=
c_user_free() so the<br>SMMU context bank is not recycled until fl-&gt;maps=
 are actually unmapped):<br>- Repeated intentional aborts leaked 0.0 GiB of=
 RAM and left compute-cb<br>=C2=A0 SMMU IOVA completely clean; subsequent H=
TP0 runs succeeded immediately.<br><br>One review note to double-check on v=
2:<br>- If an in-flight DSP response is still pending when fastrpc_device_r=
elease()<br>=C2=A0 returns (holding the last kref on fl until the rpmsg cal=
lback/workqueue<br>=C2=A0 finishes), keeping fastrpc_session_free(cctx, fl-=
&gt;sctx) in<br>=C2=A0 fastrpc_device_release() can recycle the compute-cb =
SMMU context bank<br>=C2=A0 before fastrpc_user_free() unmaps fl-&gt;maps. =
Moving fastrpc_session_free()<br>=C2=A0 into fastrpc_user_free() (after fl-=
&gt;maps are put) closes that window too.<br><br>Thanks for fixing this!<br=
></div>

--0000000000006dccf6066193f13c--
