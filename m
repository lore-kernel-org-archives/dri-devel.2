Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B1B606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GxFcGPpd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2905410EC0B;
	Tue, 29 Dec 2026 18:46:52 +0000 (UTC)
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com
 [74.125.224.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 332A010EC28
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 18:46:46 +0000 (UTC)
Received: by mail-yx1-f50.google.com with SMTP id
 956f58d0204a3-6825c5a39edso1886119d50.3
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 10:46:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798570005; cv=none;
 d=google.com; s=arc-20260327;
 b=kbMAZ8rUSXvsSi47sV1z4io/EIFAj7rytKtFob634C0nQbImQAY14fzd+fL+21llym
 nkRlrUAfr/yufgtZQQOuOf7c/oxbMH8DsKEemTsWrXKFyPxQkl6kKEp89eGe8SwuFJVs
 Vcnxfzg21J9+L+20ioioT6Zm9xzaqFViPmbE+OVQniGxFyhbKxYKndapTQmnsadUK+aD
 +9F6fte4TxGXr9Mwm+CtUpVcT6kyOqqm4qElpXxgiOUoORMHi3aT8vAMZgzcqWpWtGjh
 lmOHi1Rt0EXX95wrYMMDxPg1WaXngr+cxrX3scqv5L21Zz65cOxsorWy9uUHr2TV/D40
 6XOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
 fh=DuYxDFbykLxFTl7g52p+ksCxushUO3AMOTpSpo9WAHM=;
 b=b7mjovXa+8Zea+TEVOJTjdIlDTB0o5zKVEakoHAKt22p0NAzipwIJv0sb26zHau1Cd
 Kf4TdrLDmd2Kxo0GgKw0MgAMbAqcn9twZyoK+g/Il0sz2BUAMhEB4VE0/dBwAS9BSNcS
 8tfh/eGtlgKe3Oe70ajBWTCG4babem3sZTdyIOiovE3ls+nAq7POtlSum6dswx5E6uAy
 puDzSOD2zDgi+fwJ3SP90Bj1qELW1Rxc1sF5C/bc3NwlhQc6vjr6WUHnqhqKFZaBu24r
 X3aZafCHdkpBaqZHj1b8QY47CgLBMDfFsLzajpcoVq+xhKUeoF5bCck4+Z6r0sEYIk18
 /VGQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798570005; x=1799174805; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
 b=GxFcGPpdpS8IyhCoO7OUO90MewoV4iWZex3T5hgaoLgGfAcjkIZ+8Spb/4aQCEZSSr
 2nWezsgf4kl/TA4lmx1Sl/byFwTwhZmH0ptWqNeqKW1qI3/pcZkEyjvnVHk6MpbsWsVn
 0ClamJ6Ct8/mCBZ1mYnl1lIM8Blvh5VdjbwHX0RdcOpZxXSZQ67r/KtMsURBzzFXGM4S
 rql1NR9+MxBObx3tLbW96e5XkXDRjuDxfcEunUm4cdLOWTOcea5C9ZBCfRRWJTpP0Ld3
 1lzAjQtmILrOmeiP5I/9Af5AVIx0VhA4oHWm8jIlZyBPaVzCiCCWYHvrGbZcasDdm0qM
 9y3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798570005; x=1799174805;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6i292mOei8pf5tgccAW2Hbppp/iYZeq49keWPCmQ5Vw=;
 b=rJNYqBf9WGFUJl8n3ce598ew8/7GiV6mSoHtHQCi323OIACHJnsCFzqcgG2dWbMb8n
 +O1HFcKMtAcYQP2ZkgkP306405oCBRZXRCB7BnTYd42xIYZCGnMfQIocZAOBy/pnCKLb
 eG/reT7CboaO2/EGcy/uR7Ovnu5/e0wiyxecX1cbrsqlBCHHmS8yJyCmeALknk3xapi6
 PE4E3lXrvVuu06m33mes5FMt9/43B52gSJsiIukO1z3HpWhyQNIWBoOL1SYGbdze3eEG
 ocQlZIuK8VHcAQjv/tEyse4ZO2Ez0YCKNzb03hUAY+QKPdyIifW9glCFjK1oCsWqcNNC
 WUvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEftfS+Df0QYr7NJ/uC9v/Ey6j/DsRd5AkPmLrNb/Y8kHaeEj3oAX+sLTxPWARwvo5wszpatA5DtJ8=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGW/RqN0hghYhpgDgZJHaZkyOwcPr+vTXHbXG8lhlFGuWndUebS
 H66QCnBsGb3UKd28fdKn1aMWnwGY/leYqexkPRbs66qdBs2yO36xpdsv5ZkeJgocJKMBMFl3Tms
 B+gfmuhuMTzxy5tsSbTuiPNfj9a9l6xg=
X-Gm-Gg: AZFdTZdxt46mUr64zvusWPLHhk4ar/6eeVjVu4NSoaOkR1/1fBWQ3e9t4n80AqnesV2
 2h/62v1OAq6o2j962i03MVaStaDFHox8wY7kSXX+HnbLt8dOR9ofqtyzLwUXIZRfiHBFr44xSpr
 FIc9sGYFdLLidYXCMEatjq1fJxpR1VMVK25LyfvoA7skGR1gaS5zbZy7c0231T4poyOknKSzy4k
 BPaFiLuuJgHSGspm9bNMUnUCXj4YJhpiUkiFO062zSn1OQcJbB57w0gAr3L7PUrSOYDformdEcK
 3ey6iXG5ck7OxDEC1S+vcmSZqszTP6mXtQQwuOpWZnbZOmLtGCIqmnwwrvhZVZKjyMv1651iHP4
 AWRIMeGR6f+SNUKAYdazs9bw2ZrhPutDXGyG/ky5PtXpooyHyb50uy/miksTeb5DR4jSIaCi4dE
 iIIwo3kle3sTsiZR5Xd3kD1yOBsP1HzlEXxFgMgnCyHXkJ/AM3fPjyOqlB6JUpKeqzwn5vtSe5f
 heUDqvCyP2ZrYFjZbhu48JDjbhnAxdta+Icynv0OUmLxSwy51hmkPEZcojYHGLn5QuNXZywfCSB
 r2g2EUlL
X-Received: by 2002:a05:690e:b8a:b0:67b:ffed:e1c9 with SMTP id
 956f58d0204a3-6820eb22068mr7879893d50.37.1798570004981; Tue, 29 Dec 2026
 10:46:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261229163630.17610-1-teganjain527@gmail.com>
In-Reply-To: <20261229163630.17610-1-teganjain527@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Tue, 29 Dec 2026 20:46:08 +0200
X-Gm-Features: Aa3M54ppCfqTTo6cT2spNL0HPjGBK6mwBZSSiLOMx5QfX5YQgPaF4TTs3HujIks
Message-ID: <CAHp75VfXFAwvYTbSrZdPUb9HDH4soXyahcB7MNeCEv7ekmm2CA@mail.gmail.com>
Subject: Re: [PATCH v2] staging: fbtft: fb_ra8875: fix newlines in dev_err()
 messages
To: Tegan Jain <teganjain527@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, 
 dri-devel@lists.freedesktop.org, linux-staging@lists.linux.dev, 
 linux-fbdev@vger.kernel.org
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 6:37=E2=80=AFPM Tegan Jain <teganjain527@gmail.com>=
 wrote:
>
> Fix two missing backslashes and one missing newline in dev_err() messages=
.
> Reduce an extra exclamation point in one of the messages.

Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
